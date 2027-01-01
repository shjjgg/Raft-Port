#!/usr/bin/env python3
"""Compress the full-data OBB into a reusable DEFLATED render pack zip.

The render pack keeps every assets/bin/Data/** entry (including Managed) so it can be
used both for code-only overlay assembly (assembly drops pack's code-coupled entries and
keeps fresh ones from the code APK) and for same-build split->full assembly.
"""
import argparse
import hashlib
import os
import sys
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fastzip


def sha256_file(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(8 * 1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--obb", required=True)
    ap.add_argument("--out", default="dist/render/RaftRenderPack.zip")
    ap.add_argument("--level", type=int, default=6)
    ap.add_argument("--workers", type=int, default=4)
    args = ap.parse_args()
    os.makedirs(os.path.dirname(args.out) or ".", exist_ok=True)
    with zipfile.ZipFile(args.obb, "r", allowZip64=True) as zo:
        entries = []
        for info in zo.infolist():
            if info.is_dir():
                continue
            n = info.filename
            if not n.startswith("assets/bin/Data/"):
                continue
            off, method, crc, csize, usize, ext, flags = fastzip.local_data_offset(zo, info)
            if method != 0:
                # OBB entries are expected STORED; fall back to decompress source path not needed.
                raise RuntimeError(f"OBB entry not stored: {n} method={method}")
            entries.append({"name": n, "offset": off, "size": usize, "ext_attr": info.external_attr})
        src_path = args.obb
        fd = os.open(src_path, os.O_RDONLY)
        try:
            w = fastzip.Writer(args.out)
            try:
                n = 0
                for name, crc, usize, comp, ext in fastzip.compress_entries_parallel(
                        fd, entries, level=args.level, workers=args.workers):
                    w.add_deflated(name, crc, usize, comp, ext)
                    n += 1
                    if n % 500 == 0:
                        print(f"render-pack compressed {n}/{len(entries)}", flush=True)
            finally:
                w.close()
        finally:
            os.close(fd)
    # Verify readable zip
    with zipfile.ZipFile(args.out, "r") as z:
        cnt = sum(1 for n in z.namelist() if n.startswith("assets/bin/Data/"))
    if cnt < 1000:
        raise RuntimeError(f"render pack only has {cnt} Data entries")
    sha = sha256_file(args.out)
    with open(os.path.join(os.path.dirname(args.out) or ".", "RENDER_PACK_SHA256.txt"), "w") as f:
        f.write(f"{sha}  {os.path.basename(args.out)}\n")
    print(f"RENDER_PACK_DONE path={args.out} bytes={os.path.getsize(args.out)} entries={cnt} sha256={sha}")


if __name__ == "__main__":
    main()
