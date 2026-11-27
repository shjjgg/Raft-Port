import struct, os, json, sys

def pe_info(path):
    d = {"path": path}
    try:
        f = open(path, "rb")
        raw = f.read(0x400)
        if raw[:2] != b"MZ":
            return None
        e_lfanew = struct.unpack_from("<I", raw, 0x3c)[0]
        f.seek(e_lfanew); hdr = f.read(0x108)
        if hdr[:4] != b"PE\0\0":
            return None
        machine = struct.unpack_from("<H", hdr, 4)[0]
        nsec = struct.unpack_from("<H", hdr, 6)[0]
        chars = struct.unpack_from("<H", hdr, 20)[0]   # characteristics
        opt_magic = struct.unpack_from("<H", hdr, 24)[0]
        # data dir #14 CLR at opt + 112 (PE32+) / 96 (PE32)
        dd = 24 + (112 if opt_magic == 0x20b else 96) + 14 * 8  # data dir #14 = CLR runtime header
        clr_rva, clr_sz = struct.unpack_from("<II", hdr, dd)
        d["machine"] = {0x14c:"x86", 0x8664:"x64", 0xaa64:"arm64", 0x1c0:"arm"}.get(machine, hex(machine))
        d["is_dll"] = bool(chars & 0x2000)
        d["clr_dir"] = [clr_rva, clr_sz]
        d["kind"] = ".NET/managed" if (clr_rva and clr_sz) else "native"
        d["size"] = os.path.getsize(path)
        # section names for hint
        f.seek(e_lfanew + 24 + (240 if opt_magic==0x20b else 224))
        secs = []
        for i in range(nsec):
            b = f.read(40)
            secs.append(b[:8].rstrip(b"\0").decode("latin1"))
        d["sections"] = secs
        f.close()
        return d
    except Exception as ex:
        d["error"] = str(ex); return d

roots = sys.argv[1:]
out = []
for r in roots:
    for dp, dn, fn in os.walk(r):
        for n in fn:
            if n.lower().endswith((".dll", ".so", ".dylib")):
                p = os.path.join(dp, n)
                if n.lower().endswith(".dll"):
                    i = pe_info(p)
                    if i: i["file"]=n; i["dir"]=dp; out.append(i)
                else:
                    out.append({"file":n,"dir":dp,"kind":"ELF","path":p,"size":os.path.getsize(p)})
json.dump(out, open("Inventory/dll_inventory_raw.json","w"), ensure_ascii=False, indent=1)
from collections import Counter
print(Counter(x["kind"] for x in out))
print("total", len(out))
