import re, pickle

src = open('/tmp/uscg.cginc').read()
src = re.sub(r'#if defined\(STEREO_CUBEMAP_RENDER_ON\).*?#endif', '', src, flags=re.S)
src = re.sub(r'#if defined\(USING_STEREO_MATRICES\)\s*GLOBAL_CBUFFER_START.*?GLOBAL_CBUFFER_END', '', src, flags=re.S)


def pack_block(text):
    text = re.sub(r'//[^\n]*', '', text)
    text = re.sub(r'#.*', '', text)
    pos, used, params = 0, 0, []
    seen_names = set()
    for m in re.finditer(r'\b(float4x4|float3|float4|half3|half4|fixed4|int|int4|uint|float)\s+(\w+)\s*(?:\[\s*(\d+)\s*\])?\s*;', text):
        kind, nm, arr = m.group(1), m.group(2), m.group(3)
        is_mat = (kind == 'float4x4')
        if nm in seen_names:
            continue
        seen_names.add(nm)
        cnt = int(arr) if arr else 0
        if cnt > 0 and 'Stereo' in nm:
            continue
        mtype = 1 if kind in ('int', 'int4', 'uint') else 0
        if is_mat:
            if used != 0:
                pos += 16
                used = 0
            for e in range(max(1, cnt)):
                params.append({'name': nm, 'off': pos + 64 * e, 'rows': 4, 'cols': 4, 'asz': max(1, cnt), 'is_mat': True, 'mtype': 0, 'nbytes': 64 * cnt})
            pos += 64 * max(1, cnt)
        else:
            cm = re.match(r'(?:float|half|fixed|int)(\d)?', kind)
            comps = int(cm.group(1)) if (cm and cm.group(1)) else 1
            if cnt > 1:
                if used != 0:
                    pos += 16
                    used = 0
                params.append({'name': nm, 'off': params and pos or pos, 'rows': 1, 'cols': comps, 'asz': cnt, 'is_mat': False, 'mtype': mtype, 'nbytes': 16 * cnt})
                params[-1]['off'] = pos
                pos += 16 * cnt
            else:
                need = comps * 4
                if used + need > 16:
                    pos += 16
                    used = 0
                off = pos + used
                params.append({'name': nm, 'off': off, 'rows': 1, 'cols': comps, 'asz': 1, 'is_mat': False, 'mtype': mtype, 'nbytes': need})
                used += need
                if used == 16:
                    pos += 16
                    used = 0
    total = pos + (16 if used else 0)
    return total, params


layouts = {}
for m in re.finditer(r'CBUFFER_START\((\w+)\)(.*?)CBUFFER_END', src, re.S):
    cn, body = m.group(1), m.group(2)
    total, ps = pack_block(body)
    dd = {'_byteSize': total}
    for p in ps:
        dd[(p['name'], p['off'])] = p
    layouts[cn] = dd

expected = {'UnityPerCamera': 144, 'UnityPerCameraRare': 352, 'UnityLighting': 768, 'UnityShadows': 416, 'UnityPerDraw': 176, 'UnityPerDrawRare': 64, 'UnityPerFrame': 368, 'UnityReflectionProbes': 128, 'UnityProbeVolume': 112, 'UnityLightmaps': 32}
for cn, ex in expected.items():
    print(cn, 'size', layouts[cn]['_byteSize'], 'expect', ex)
    assert layouts[cn]['_byteSize'] == ex, cn

anchors = [
    ('UnityPerCamera', '_ProjectionParams', 80), ('UnityPerCamera', '_CosTime', 32),
    ('UnityPerCameraRare', 'unity_CameraToWorld', 288), ('UnityPerDraw', 'unity_WorldTransformParams', 144),
    ('UnityLighting', 'unity_SHAr', 624), ('UnityLighting', 'unity_OcclusionMaskSelector', 736),
    ('UnityShadows', 'unity_WorldToShadow', 128), ('UnityReflectionProbes', 'unity_SpecCube1_HDR', 112),
    ('UnityProbeVolume', 'unity_ProbeVolumeWorldToObject', 16), ('UnityPerFrame', 'unity_MatrixV', 144),
    ('UnityPerFrame', 'unity_MatrixInvV', 208), ('UnityPerFrame', 'unity_MatrixVP', 272), ('UnityPerFrame', 'unity_ShadowColor', 352),
]
def ggot_ok(got, w):
    return bool(got) and got[0] == w
for cb, nm, w in anchors:
    got = sorted(k[1] for k in layouts[cb] if isinstance(k, tuple) and k[0] == nm)
    assert ggot_ok(got, w), (cb := cb, nm, got, w)

pickle.dump(layouts, open('/tmp/builtin_cginc_layouts.pkl', 'wb'))
print('CGINC BUILTIN LAYOUTS ALL VERIFIED')
