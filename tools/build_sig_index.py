import glob, os, json, collections, sys
sys.path.insert(0, "_tools")
import dxbc_sig

def key(eles, with_reg=True):
    return ";".join(f"{e['sem']}{e['idx']}:{e['comp']}:r{e['reg']}:{e['mask']:02x}" for e in eles)

agg = {}
files = glob.glob("Evidence/Shaders/bin/*.dxbc")
for f in files:
    name = os.path.basename(f).split(".p")[0]
    info = dxbc_sig.one(f)
    a = agg.setdefault(name, {"variants": 0, "programs": collections.Counter(), "sm": set(),
                              "vs_in": collections.Counter(), "vs_out": collections.Counter(),
                              "ps_in": collections.Counter(), "ps_out": collections.Counter(),
                              "instanced": 0})
    a["variants"] += 1
    pt = info.get("program_type", "?")
    a["programs"][pt] += 1
    if "major" in info: a["sm"].add(f"{info['major']}.{info['minor']}")
    if pt == "vertex":
        if "ISGN" in info: a["vs_in"][key(info["ISGN"])] += 1
        if "OSGN" in info:
            a["vs_out"][key(info["OSGN"])] += 1
            if any(e["sem"].startswith("SV_InstanceID") for e in info["ISGN"]): a["instanced"] += 1
    elif pt == "pixel":
        if "ISGN" in info: a["ps_in"][key(info["ISGN"])] += 1
        if "OSGN" in info: a["ps_out"][key(info["OSGN"])] += 1

out = {}
for name, a in sorted(agg.items()):
    out[name] = {
        "variants": a["variants"],
        "programs": dict(a["programs"]),
        "shader_model": sorted(a["sm"]),
        "instanced_variants": a["instanced"],
        "vs_inputs": [{"sig": k, "count": v} for k, v in a["vs_in"].most_common(6)],
        "vs_outputs": [{"sig": k, "count": v} for k, v in a["vs_out"].most_common(4)],
        "ps_inputs": [{"sig": k, "count": v} for k, v in a["ps_in"].most_common(4)],
        "ps_outputs": [{"sig": k, "count": v} for k, v in a["ps_out"].most_common(4)],
    }
json.dump(out, open("Evidence/dxbc_signatures.json", "w"), ensure_ascii=False, indent=1)
print("shaders:", len(out), "variants:", len(files))
print("sm 分布:", collections.Counter(tuple(v["shader_model"]) for v in out.values()))
print("含实例化变体的 shader:", sum(1 for v in out.values() if v["instanced_variants"]))
