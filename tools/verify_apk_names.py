"""验收：直接解 APK 里的 level0.split*，统计 GameObject 的 m_Name 空/非空。
用法: python3 tools/verify_apk_names.py <apk> [<apk2> ...]
"""
import sys, os, zipfile, tempfile, UnityPy

def check(apk):
    z = zipfile.ZipFile(apk)
    splits = [n for n in z.namelist() if n.startswith('assets/bin/Data/') and '/level0' in n]
    if not splits:
        print(f'{apk}: no level0 found'); return
    tmp = tempfile.mkdtemp()
    for n in splits:
        open(os.path.join(tmp, os.path.basename(n)), 'wb').write(z.read(n))
    env = UnityPy.load(tmp)
    total = empty = 0
    samples = []
    for o in env.objects:
        if o.type.name != 'GameObject':
            continue
        try:
            nm = o.read().m_Name
        except Exception:
            nm = None
        total += 1
        if not nm:
            empty += 1
        elif len(samples) < 10:
            samples.append(nm)
    print(f'{os.path.basename(apk)}: GO total={total} empty={empty} named={total-empty}')
    print('  samples:', samples)

if __name__ == '__main__':
    for p in sys.argv[1:]:
        check(p)
