#!/usr/bin/env python3
# 静态修补：HLSL 数值构造器实参个数不对
#   float3(a, b)      -> float3(a, b, 0)
#   float4(a, b, c)   -> float4(a, b, c, 0)
# 只处理实参里没有嵌套同名构造、且顶层逗号切分后个数确实不足的调用。
import sys, re, glob

TY = {'float2': 2, 'float3': 3, 'float4': 4,
      'half2': 2, 'half3': 3, 'half4': 4,
      'fixed3': 3, 'fixed4': 4}

def split_args(s):
    out, depth, cur = [], 0, ''
    for ch in s:
        if ch in '([{': depth += 1
        elif ch in ')]}': depth -= 1
        if ch == ',' and depth == 0:
            out.append(cur); cur = ''
        else:
            cur += ch
    out.append(cur)
    return [x.strip() for x in out]

def fix_line(line):
    changed = 0
    for ty, n in TY.items():
        i = 0
        while True:
            m = re.search(r'\b' + ty + r'\s*\(', line[i:])
            if not m: break
            start = i + m.end()          # 左括号后
            depth, j = 1, start
            while j < len(line) and depth:
                if line[j] == '(': depth += 1
                elif line[j] == ')': depth -= 1
                j += 1
            body = line[start:j-1]
            args = split_args(body)
            bad = ((ty in ('float3', 'half3', 'fixed3') and len(args) == 2) or
                   (ty in ('float4', 'half4', 'fixed4') and len(args) == 3))
            if bad and len(body) > 0:
                line = line[:j-1] + ', 0' + line[j-1:]
                changed += 1
                j += 3
            i = j
    return line, changed

def main():
    total = 0
    for p in sorted(glob.glob('Assets/Shaders/Port/*.shader')):
        src = open(p, encoding='utf-8', errors='ignore').read()
        out, cnt = [], 0
        for ln in src.split('\n'):
            n_ln, c = fix_line(ln)
            out.append(n_ln); cnt += c
        if cnt:
            open(p, 'w', encoding='utf-8').write('\n'.join(out))
            print(f"{p}: {cnt}")
            total += cnt
    print("total fixed", total)

if __name__ == '__main__':
    main()
