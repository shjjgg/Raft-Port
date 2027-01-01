#!/usr/bin/env python3
"""V3 Shader cross-verification tool (static preflight + optional SPIR-V validation).

Static mode (pure stdlib, runs on stock GitHub Runner python3 in ~2 seconds):
    python3 tools/shader_direct_v3/audit_shaders.py --shader-dir Assets/Shader --static

SPIR-V mode (compiles every Pass vert/frag with Microsoft DXC and validates via Khronos spirv-val):
    python3 tools/shader_direct_v3/audit_shaders.py --shader-dir Assets/Shader --spirv-check \
        --dxc /path/to/dxc --spirv-val /path/to/spirv-val

Static checks:
  1. Shader header, CGPROGRAM/ENDCG pairs, brace and preprocessor #if/#endif balance;
  2. Forbid redeclaring Unity auto-injected built-in globals at Pass top level;
  3. Allow glstate_lightmodel_ambient / glstate_matrix_projection only inside a GLCore-exclusion guard;
  4. Guard known Cube/3D global/built-in textures against regressing back to Texture2D.
"""
import argparse
import glob
import os
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

UNITY_BUILTIN_GLOBALS = frozenset({
    '_ProjectionParams',
    '_Time',
    '_WorldSpaceLightPos0',
    '_SinTime',
    'unity_CameraWorldClipPlanes',
    'unity_MatrixVP',
    'unity_ObjectToWorld',
    'unity_WorldToObject',
    'unity_SpecCube0',
    'unity_SpecCube1',
})

GLCORE_GLOBALS = frozenset({
    'glstate_lightmodel_ambient',
    'glstate_matrix_projection',
})

EXPECTED_TEX_KIND = {
    'unity_SpecCube1': 'TextureCube',
    '_Azure_StarNoiseTexture': 'TextureCube',
    '_Azure_StarfieldTexture': 'TextureCube',
    'unity_ProbeVolumeSH': 'Texture3D',
    '_DitherMaskLOD': 'Texture3D',
}

REQUIRED_GUARD_CONDITIONS = {
    'unity_AmbientSky': '!defined(SHADER_API_GLCORE)',
    'unity_ShadowSplitSpheres': 'defined(SHADER_API_GLCORE)',
}


SPIRV_PRELUDE = (
    'float4 _ProjectionParams;\n'
    'float4 _Time;\n'
    'float4 _WorldSpaceLightPos0;\n'
    'float4 unity_CameraWorldClipPlanes[6];\n'
    'float4x4 unity_MatrixVP;\n'
    'float4x4 unity_ObjectToWorld;\n'
    'float4x4 unity_WorldToObject;\n'
    'float4 _SinTime;\n'
    'TextureCube unity_SpecCube0;\n'
    'TextureCube unity_SpecCube1;\n'
)


def strip_comments(s):
    s = re.sub(r'/\*.*?\*/', '', s, flags=re.S)
    return re.sub(r'//[^\n]*', '', s)


def check_static(shader_dir):
    issues = []
    files = sorted(glob.glob(os.path.join(shader_dir, '*.shader')))
    if not files:
        issues.append('NO_SHADER_FILES in ' + shader_dir)
        return issues, 0, 0

    decl_re = re.compile(
        r'^(?:float4x4|float4|float3|float2|float|int4|int|uint4|uint|half4|half|Texture\w+|Sampler\w+)\s+'
        r'(\w+)\s*(?:\[|\s*;)')

    total_blocks = 0
    for fp in files:
        fn = os.path.basename(fp)
        text = strip_comments(open(fp, encoding='utf-8', errors='replace').read())
        if not re.search(r'^\s*Shader\s+"[^"]+"', text, re.M):
            issues.append(fn + ': missing Shader "..." header')
        if len(re.findall(r'\bCGPROGRAM\b', text)) + len(re.findall(r'\bCGINCLUDE\b', text)) != len(re.findall(r'\bENDCG\b', text)):
            issues.append(fn + ': CGPROGRAM / ENDCG count mismatch')

        blocks = re.findall(r'\b(?:CGPROGRAM|CGINCLUDE)\b(.*?)\bENDCG\b', text, re.S)
        total_blocks += len(blocks)
        for bi, b in enumerate(blocks):
            brace_depth = 0
            pp_stack = []
            for lno, line in enumerate(b.splitlines(), 1):
                s = line.strip()
                mp = re.match(r'#\s*(if|ifdef|ifndef|else|endif)\b(.*)', s)
                if mp:
                    kind, rest = mp.group(1), mp.group(2).strip()
                    if kind in ('if', 'ifdef', 'ifndef'):
                        pp_stack.append(kind + ' ' + rest)
                    elif kind == 'else' and pp_stack:
                        pp_stack[-1] = 'ELSE'
                    elif kind == 'endif':
                        if pp_stack:
                            pp_stack.pop()
                        else:
                            issues.append(f'{fn}: pass {bi} L{lno}: unmatched #endif')
                    continue
                was_top = (brace_depth == 0)
                brace_depth += line.count('{') - line.count('}')
                if not was_top:
                    continue
                md = decl_re.match(s)
                if not md:
                    continue
                name = md.group(1)
                if name in UNITY_BUILTIN_GLOBALS:
                    issues.append(f'{fn}: pass {bi}: redeclares Unity built-in "{name}"')
                if name in GLCORE_GLOBALS:
                    guarded = any('!defined(SHADER_API_GLCORE)' in g for g in pp_stack)
                    if not guarded:
                        issues.append(f'{fn}: pass {bi}: glstate global "{name}" not guarded against GLCore')
                    elif name == 'glstate_lightmodel_ambient' and not any('!defined(UNITY_NO_FULL_STANDARD_SHADER)' in g for g in pp_stack):
                        issues.append(f'{fn}: pass {bi}: glstate_lightmodel_ambient guard missing UNITY_NO_FULL_STANDARD_SHADER')
                if name in REQUIRED_GUARD_CONDITIONS:
                    want = REQUIRED_GUARD_CONDITIONS[name]
                    if not any(want in g for g in pp_stack):
                        issues.append(f'{fn}: pass {bi}: "{name}" must only be declared inside `#if {want}`')
                if s.startswith('Texture2D ') and name in EXPECTED_TEX_KIND:
                    issues.append(f'{fn}: pass {bi}: "{name}" should be {EXPECTED_TEX_KIND[name]} not Texture2D')
            if brace_depth != 0:
                issues.append(f'{fn}: pass {bi}: unbalanced braces (net={brace_depth})')
            if pp_stack:
                issues.append(f'{fn}: pass {bi}: unclosed #if stack')
    return issues, len(files), total_blocks


def run_spirv_one_file(fp, dxc, spirv_val, out_dir, lib_dir):
    env = dict(os.environ)
    if lib_dir:
        old = env.get('LD_LIBRARY_PATH', '')
        env['LD_LIBRARY_PATH'] = lib_dir + (':' + old if old else '')
    txt = strip_comments(open(fp, encoding='utf-8').read())
    blocks = re.findall(r'\bCGPROGRAM\b(.*?)\bENDCG\b', txt, re.S)
    fn = os.path.basename(fp)[:-7]
    errs = []
    njobs = 0
    for bi, orig_b in enumerate(blocks):
        mv = re.search(r'#\s*pragma\s+vertex\s+(\w+)', orig_b)
        mf = re.search(r'#\s*pragma\s+fragment\s+(\w+)', orig_b)
        b = strip_shader_pragmas(orig_b)
        ve = mv.group(1) if mv else 'vert'
        fe = mf.group(1) if mf else 'frag'
        hlp = os.path.join(out_dir, f'{fn}__b{bi}.hlsl')
        with open(hlp, 'w') as fh:
            fh.write(SPIRV_PRELUDE + b + '\n')
        for stg, prof, entry in (('vs', 'vs_6_0', ve), ('ps', 'ps_6_0', fe)):
            njobs += 1
            tag = f'{fn}__b{bi}_{stg}'
            spv = os.path.join(out_dir, tag + '.spv')
            r = subprocess.run(
                [dxc, '-HV 2018', '-spirv', '-fspv-target-env=vulkan1.1', '-T', prof, '-E', entry, hlp, '-Fo', spv],
                env=env, capture_output=True, text=True, timeout=120)
            if r.returncode != 0:
                msgs = [l for l in ((r.stdout or '') + (r.stderr or '')).splitlines() if ': error:' in l]
                errs.append(f'{tag}: {msgs[:2]}')
            elif spirv_val:
                rv = subprocess.run([spirv_val, '--target-env', 'vulkan1.1', spv], capture_output=True, text=True, timeout=60)
                if rv.returncode != 0:
                    errs.append(f'{tag} spirv-val: {(rv.stdout + rv.stderr)[:160]}')
    return errs, njobs


def strip_shader_pragmas(b):
    return '\n'.join(l for l in b.splitlines() if not l.strip().startswith('#pragma'))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--shader-dir', default='Assets/Shader')
    ap.add_argument('--static', action='store_true')
    ap.add_argument('--spirv-check', action='store_true')
    ap.add_argument('--dxc', default='/home/user/tools/dxc22/bin/x64/dxc')
    ap.add_argument('--spirv-val', default='/tmp/SPIRV-Tools/build/tools/spirv-val')
    ap.add_argument('--dxc-lib-dir', default='/home/user/tools/dxc22/lib/x64')
    args = ap.parse_args()

    rc = 0
    issues, nf, nb = check_static(args.shader_dir)
    print(f'[audit] static files={nf} passes={nb} issues={len(issues)}', flush=True)
    for x in issues[:40]:
        print('  ISSUE:', x, flush=True)
    if issues:
        rc = 1

    if args.spirv_check:
        out_dir = '/tmp/spirv_audit_repo'
        os.makedirs(out_dir, exist_ok=True)
        files = sorted(glob.glob(os.path.join(args.shader_dir, '*.shader')))
        all_errs = []
        total_jobs = 0
        with ThreadPoolExecutor(max_workers=4) as ex:
            futs = [ex.submit(run_spirv_one_file, fp, args.dxc, args.spirv_val, out_dir, args.dxc_lib_dir) for fp in files]
            for fut in futs:
                e, n = fut.result()
                all_errs.extend(e)
                total_jobs += n
        print(f'[audit] spirv jobs={total_jobs} failures={len(all_errs)}', flush=True)
        for e in all_errs[:20]:
            print('  SPIRV_FAIL:', e, flush=True)
        if all_errs:
            rc = 1
    sys.exit(rc)


if __name__ == '__main__':
    main()
