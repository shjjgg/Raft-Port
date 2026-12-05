import json,re,collections,pathlib
PORT=pathlib.Path('Assets/Shaders/Port')
errs=json.load(open('Evidence/hlsl_check.json'))
byfile=collections.defaultdict(list)
for e in errs: byfile[e['file']].append(e)

def types_of(text):
    d={}
    for m in re.finditer(r'\b(float|half|int|uint)([1-4])\s+([A-Za-z_0-9]+)\s*[;=]',text):
        d[m.group(3)]='%s%s'%(m.group(1),m.group(2))
    return d

def rettypes(text):
    # 记录每个函数名 -> 返回类型
    d={}
    for m in re.finditer(r'\b(float[1-4]|half[1-4]|void)\s+([A-Za-z_0-9]+)\s*\(',text):
        d[m.group(2)]=m.group(1)
    return d

tot=0
for fn,es in byfile.items():
    p=PORT/fn
    text=p.read_text(encoding='utf-8')
    tl=text.split('\n')
    tmap=types_of(text)
    lines=sorted({e['line'] for e in es}, reverse=True)
    for no in lines:
        line=tl[no-1]
        m=re.match(r'^(\s*)([A-Za-z_0-9]+)\s*=\s*(.+);\s*$',line)
        m2=re.match(r'^(\s*)(float|half|int|uint)([1-4])\s+([A-Za-z_0-9]+)\s*=\s*(.+);\s*$',line)
        if m:
            ind,var,rhs=m.groups()
            t=tmap.get(var)
            if not t: continue
            tl[no-1]=f"{ind}{var} = {t}({rhs});"; tot+=1
        elif m2:
            ind,base,w,var,rhs=m2.groups()
            tl[no-1]=f"{ind}{base}{w} {var} = {base}{w}({rhs});"; tot+=1
    p.write_text('\n'.join(tl),encoding='utf-8')
print("patched lines",tot)
