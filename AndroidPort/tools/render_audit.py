"""RenderAudit — 像素级回归比对器（纯 CPU，不依赖 Unity / GPU）。

两种模式：
  regress  候选用重建 shader 渲染，基准是上一版重建的渲染结果。判据：逐像素完全相等（容差 0）。
  fidelity 候选用重建 shader 渲染，基准是 PC 原版同场景截图。判据：|Δ|≤1/255 的比例 ≥99.5%，
           且结构相似度 ≥0.999（跨 GPU 的舍入差异允许 1 个色阶，结构差异不允许）。

参数漂移单独检查：两份 params.json 只要有一个数值不同，像素比对就失去意义，直接判 FAIL。
这条规则是为了防止"图好看但其实喂了不同材质参数"的假通过。

用法：
  python3 render_audit.py --ref A --cand B --out report.json [--mode regress|fidelity]
  python3 render_audit.py --selftest
"""

import argparse
import json
import os
import sys

import numpy as np
from PIL import Image


def load_rgb(path):
    im = Image.open(path).convert("RGB")
    return np.asarray(im, dtype=np.int16)


def ssim_block(a, b, block=8):
    """块级 SSIM 的均值。够用即可：目的不是评画质，而是抓"结构变了"。"""
    h, w, _ = a.shape
    h2, w2 = h - h % block, w - w % block
    if h2 == 0 or w2 == 0:
        return 1.0
    A = a[:h2, :w2].astype(np.float64).reshape(h2 // block, block, w2 // block, block, 3)
    B = b[:h2, :w2].astype(np.float64).reshape(h2 // block, block, w2 // block, block, 3)
    A = A.mean(axis=(1, 3))
    B = B.mean(axis=(1, 3))
    C1, C2 = (0.01 * 255) ** 2, (0.03 * 255) ** 2
    muA, muB = A.mean(axis=2), B.mean(axis=2)
    vA, vB = A.var(axis=2), B.var(axis=2)
    cov = ((A - muA[..., None]) * (B - muB[..., None])).mean(axis=2)
    num = (2 * muA * muB + C1) * (2 * cov + C2)
    den = (muA ** 2 + muB ** 2 + C1) * (vA + vB + C2)
    return float((num / den).mean())


def compare_pair(ref, cand, mode):
    d = cand.astype(np.int32) - ref.astype(np.int32)
    ad = np.abs(d)
    mse = float((d.astype(np.float64) ** 2).mean())
    psnr = float("inf") if mse == 0 else float(10 * np.log10(255.0 ** 2 / mse))
    res = {
        "maxabs": int(ad.max()) if ad.size else 0,
        "meanabs": float(ad.mean()),
        "psnr": psnr,
        "pct_gt0": float((ad > 0).mean()) * 100,
        "pct_gt1": float((ad > 1).mean()) * 100,
        "pct_gt2": float((ad > 2).mean()) * 100,
        "pct_gt5": float((ad > 5).mean()) * 100,
        "ssim": ssim_block(ref, cand),
    }
    if mode == "regress":
        res["pass"] = (res["maxabs"] == 0)
    else:
        res["pass"] = (res["pct_gt1"] <= 0.5) and (res["ssim"] >= 0.999)
    return res, d


def diff_heatmap(d, path):
    m = np.abs(d).max(axis=2).astype(np.float64)
    if m.max() > 0:
        m = m / m.max()
    rgb = (np.stack([m, np.zeros_like(m), 1 - m], axis=2) * 255).astype(np.uint8)
    Image.fromarray(rgb).save(path)


def flat_params(obj, prefix=""):
    out = {}
    if isinstance(obj, dict):
        for k, v in obj.items():
            out.update(flat_params(v, f"{prefix}.{k}" if prefix else str(k)))
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            out.update(flat_params(v, f"{prefix}[{i}]"))
    else:
        out[prefix] = obj
    return out


def param_drift(a, b, rel_tol=1e-9):
    fa, fb = flat_params(a), flat_params(b)
    drift = []
    for k in sorted(set(fa) | set(fb)):
        if k not in fa or k not in fb:
            drift.append({"key": k, "ref": fa.get(k), "cand": fb.get(k), "kind": "missing"})
            continue
        va, vb = fa[k], fb[k]
        if isinstance(va, (int, float)) and isinstance(vb, (int, float)):
            if not (abs(va - vb) <= rel_tol * max(1.0, abs(va), abs(vb))):
                drift.append({"key": k, "ref": va, "cand": vb, "kind": "value"})
        elif va != vb:
            drift.append({"key": k, "ref": va, "cand": vb, "kind": "value"})
    return drift


def run(ref_dir, cand_dir, out_path, mode, params_ref=None, params_cand=None):
    names = sorted(set(os.listdir(ref_dir)) & set(os.listdir(cand_dir)))
    names = [n for n in names if n.lower().endswith(".png")]
    if not names:
        print("[audit] 没有可比对的 PNG")
        return 2

    report = {"mode": mode, "pairs": [], "param_drift": [], "pass": True}
    if params_ref and params_cand:
        with open(params_ref, encoding="utf-8") as f:
            a = json.load(f)
        with open(params_cand, encoding="utf-8") as f:
            b = json.load(f)
        report["param_drift"] = param_drift(a, b)
        if report["param_drift"]:
            report["pass"] = False

    for n in names:
        ref = load_rgb(os.path.join(ref_dir, n))
        cand = load_rgb(os.path.join(cand_dir, n))
        if ref.shape != cand.shape:
            report["pairs"].append({"name": n, "pass": False, "error": f"size {ref.shape} vs {cand.shape}"})
            report["pass"] = False
            continue
        r, d = compare_pair(ref, cand, mode)
        r["name"] = n
        report["pairs"].append(r)
        diff_heatmap(d, os.path.join(os.path.dirname(out_path), "diff_" + n))
        if not r["pass"]:
            report["pass"] = False

    with open(out_path, "w", encoding="utf-8") as f:
        json.dump(report, f, ensure_ascii=False, indent=2)

    worst = max((p.get("maxabs", 0) for p in report["pairs"]), default=0)
    print(f"[audit] mode={mode} pairs={len(report['pairs'])} worst_maxabs={worst} "
          f"param_drift={len(report['param_drift'])} -> {'PASS' if report['pass'] else 'FAIL'}")
    return 0 if report["pass"] else 1


def selftest():
    """自测：用已知答案的合成图验证指标计算与判定，不依赖任何外部素材。"""
    ok = True
    rng = np.random.default_rng(0)
    ref = rng.integers(0, 256, (64, 64, 3), dtype=np.int16)
    same = ref.copy()
    r, _ = compare_pair(ref, same, "regress")
    ok &= (r["maxabs"] == 0 and r["pass"] and abs(r["ssim"] - 1.0) < 1e-9)

    one = ref.copy()
    one[0, 0, 0] = (one[0, 0, 0] + 1) % 256          # 单像素差 1 个色阶
    r2, _ = compare_pair(ref, one, "regress")
    ok &= (r2["maxabs"] == 1 and not r2["pass"])
    r3, _ = compare_pair(ref, one, "fidelity")
    expect_pct = 100.0 / (64 * 64 * 3)
    ok &= (abs(r3["pct_gt0"] - expect_pct) < 1e-9 and r3["pass"] and r3["pct_gt1"] == 0.0)

    drift = param_drift({"a": 1.0, "b": {"c": 2}}, {"a": 1.0, "b": {"c": 3}})
    ok &= (len(drift) == 1 and drift[0]["key"] == "b.c")
    ok &= (param_drift({"a": 1.0}, {"a": 1.0}) == [])

    print("[selftest]", "OK" if ok else "FAILED")
    if not ok:
        print("  regress same :", r)
        print("  regress +1   :", r2)
        print("  fidelity +1  :", r3, "expect pct", expect_pct)
        print("  drift        :", drift)
    return 0 if ok else 1


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ref")
    ap.add_argument("--cand")
    ap.add_argument("--out", default="render_audit_report.json")
    ap.add_argument("--mode", default="regress", choices=["regress", "fidelity"])
    ap.add_argument("--params-ref")
    ap.add_argument("--params-cand")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    if not a.ref or not a.cand:
        ap.error("需要 --ref 与 --cand")
    return run(a.ref, a.cand, a.out, a.mode, a.params_ref, a.params_cand)


if __name__ == "__main__":
    sys.exit(main())
