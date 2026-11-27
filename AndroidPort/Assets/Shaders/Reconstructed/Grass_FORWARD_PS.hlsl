// Grass FORWARD — Pixel Shader, reconstructed from DXBC disassembly.
// Source: Evidence/disasm/Grass/Grass.p0.16.ps.asm (181 instructions, 0 raw).
// Every statement carries the disassembly index it came from. Register names (r0..r9) mirror
// the assembly so the two can be diffed line by line; numeric equivalence is checked by
// _tools/ps_diff.py (DXBC VM vs this file transliterated into _tools/ps_twin_grass.py).
//
// 掩码读法（重要）：DXBC 的写掩码是"按位号取源分量"。`mad r1.xzw, r4.xxyz, ...` 表示
// dest.x←src[0]=x、dest.z←src[2]=y、dest.w←src[3]=z，而不是顺序取前三个分量。
//
// 常量来源：cb0=$Globals(slot0) / cb1=UnityPerCamera(slot1) / cb2=UnityLighting(slot2) 三者的
// 行号已由 Shader.json 的 offset 与 bindings 证实；cb3 / cb4 在序列化里没有名字，只用行号。
//
// 输入语义：v3 参与世界空间运算 → 世界坐标；v2 参与归一化与点积 → 法线；v1 → uv；v4 直接加进
// 球谐结果 → 顶点自带 SH 环境光。与 VS 的同序输出一致。
//
// 未证实项：t1/t2 的 samplel LOD 立即数 0x40C00000（= float 6.0）；t3 是否两处同一张图。

cbuffer CB0 : register(b0) { float4 cb0[8]; };   // $Globals
cbuffer CB1 : register(b1) { float4 cb1[5]; };   // UnityPerCamera
cbuffer CB2 : register(b2) { float4 cb2[47]; };  // UnityLighting
cbuffer CB3 : register(b3) { float4 cb3[8]; };   // 未定名
cbuffer CB4 : register(b4) { float4 cb4[7]; };   // 未定名

Texture2D    t0 : register(t0);
Texture2D    t1 : register(t1);
Texture2D    t2 : register(t2);
Texture2D    t3 : register(t3);
SamplerState s0 : register(s0);
SamplerState s1 : register(s1);
SamplerState s2 : register(s2);

struct PSIn
{
    float2 v1 : TEXCOORD0;
    float3 v2 : TEXCOORD1;
    float3 v3 : TEXCOORD2;
    float3 v4 : TEXCOORD3;
};

#define LOD_T1 6.0f   // 0x40C00000 —— 待验证

float4 main(PSIn i) : SV_Target
{
    float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
    float4 r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
    float3 old = 0;

    // [18..21] 视线
    r0.xyz = cb1[4].xyz - i.v3;
    r0.w   = dot(r0.xyz, r0.xyz);
    r0.w   = rsqrt(r0.w);
    r1.xyz = r0.xyz * r0.w;

    // [22..23] 主贴图
    r2.xy = i.v1 * cb0[5].xy + cb0[5].zw;
    r2    = t0.Sample(s2, r2.xy);

    // [24..27] 染色 + alpha clip
    r2.xyz = r2.xyz * cb0[6].xyz;
    r1.w   = r2.w - cb0[7].x;
    if (r1.w < 0) discard;

    // [28..44] 区块 A
    bool useZone = (cb4[0].x == 1.0f);
    if (useZone)
    {
        bool doXform = (cb4[0].y == 1.0f);
        float3 p = i.v3.y * cb4[2].xyz + i.v3.x * cb4[1].xyz + i.v3.z * cb4[3].xyz + cb4[4].xyz;
        r3.xyz = doXform ? p : i.v3;
        r3.xyz = r3.xyz - cb4[6].xyz;
        old = r3.xyz;
        r3.y = old.x * cb4[5].x;
        r3.z = old.y * cb4[5].y;
        r3.w = old.z * cb4[5].z;
        r2.w = r3.y * 0.25f + 0.75f;
        r3.y = cb4[0].z * 0.5f + 0.75f;
        r3.x = max(r2.w, r3.y);
        r3   = t3.Sample(s1, float2(r3.x, r3.z));
    }
    else
    {
        r3 = float4(1, 1, 1, 1);
    }

    // [45] 阴影强度
    r2.w = saturate(dot(r3, cb2[46]));

    // [46..48] 反射向量
    r3.x = dot(-r1.xyz, i.v2);
    r3.x = r3.x + r3.x;
    r3.xyz = -(r3.x * i.v2) - r1.xyz;

    // [49] 阴影 × 光色
    r4.xyz = r2.w * cb0[2].xyz;

    // [50..80] 环境项：zone 开 → t3 三采样（[56] 的 movc 决定用变换坐标还是世界坐标）；否则球谐
    if (useZone)
    {
        bool doXform2 = (cb4[0].y == 1.0f);          // [51]
        float3 q = i.v3.y * cb4[2].xyz + i.v3.x * cb4[1].xyz + i.v3.z * cb4[3].xyz + cb4[4].xyz;
        r5.xyz = doXform2 ? q : i.v3;               // [56] movc
        r5.xyz = r5.xyz - cb4[6].xyz;
        old = r5.xyz;
        r5.y = old.x * cb4[5].x;
        r5.z = old.y * cb4[5].y;
        r5.w = old.z * cb4[5].z;
        r1.w = r5.y * 0.25f;
        r2.w = cb4[0].z * 0.5f;
        r3.w = -cb4[0].z * 0.5f + 0.25f;
        r1.w = max(r1.w, r2.w);
        r5.x = min(r3.w, r1.w);

        float2 uvq = float2(r5.x, r5.z);
        r6 = saturate(t3.Sample(s1, uvq));
        r7 = saturate(t3.Sample(s1, uvq + float2(0.25f, 0)));
        r5.xyz = float3(uvq.x + 0.5f, uvq.y, r5.w);
        r5 = saturate(t3.Sample(s1, float2(r5.x, r5.y)));

        r8.xyz = i.v2;
        r8.w   = 1;
        r6.x = dot(r6, r8);
        r6.y = dot(r7, r8);
        r6.z = dot(r5, r8);
    }
    else
    {
        r5.xyz = i.v2;
        r5.w   = 1;
        r6.x = dot(cb2[39], r5);
        r6.y = dot(cb2[40], r5);
        r6.z = dot(cb2[41], r5);
    }

    // [81..82] 叠顶点 SH 并截断负值（无条件执行）
    r5.xyz = r6.xyz + i.v4;
    r5.xyz = max(r5.xyz, float3(0, 0, 0));

    // [83..100] 第一通道距离衰减
    if (cb3[2].w > 0)
    {
        float len = rsqrt(dot(r3.xyz, r3.xyz));
        float3 dir = len * r3.xyz;
        float3 a = (cb3[0].xyz - i.v3) / dir;
        float3 c = (cb3[1].xyz - i.v3) / dir;
        float3 t = float3(dir.x > 0 ? a.x : c.x, dir.y > 0 ? a.y : c.y, dir.z > 0 ? a.z : c.z);
        float tmin = min(t.y, t.x);
        tmin = min(t.z, tmin);
        r7.xyz = i.v3 - cb3[2].xyz;
        r6.xyz = dir * tmin + r7.xyz;
    }
    else
    {
        r6.xyz = r3.xyz;
    }

    // [101] 采样 t1
    r6 = saturate(t1.SampleLevel(s0, r6.xyz, LOD_T1));

    // [102..108] 透明度曲线
    r1.w = r6.w - 1.0f;
    r1.w = cb3[3].w * r1.w + 1.0f;
    r1.w = log(r1.w);
    r1.w = r1.w * cb3[3].y;
    r1.w = exp(r1.w);
    r1.w = r1.w * cb3[3].x;
    r7.xyz = r6.xyz * r1.w;

    // [109..137] 第二通道 + 线性混合
    if (cb3[1].w < 0.99999f)
    {
        if (cb3[6].w > 0)
        {
            float len2 = rsqrt(dot(r3.xyz, r3.xyz));
            float3 dir2 = len2 * r3.xyz;
            float3 a2 = (cb3[4].xyz - i.v3) / dir2;
            float3 c2 = (cb3[5].xyz - i.v3) / dir2;
            float3 t2v = float3(dir2.x > 0 ? a2.x : c2.x, dir2.y > 0 ? a2.y : c2.y, dir2.z > 0 ? a2.z : c2.z);
            float tmin2 = min(t2v.y, t2v.x);
            tmin2 = min(t2v.z, tmin2);
            r9.xyz = i.v3 - cb3[6].xyz;
            r3.xyz = dir2 * tmin2 + r9.xyz;
        }

        r3 = saturate(t2.SampleLevel(s0, r3.xyz, LOD_T1));

        r2.w = r3.w - 1.0f;
        r2.w = cb3[7].w * r2.w + 1.0f;
        r2.w = log(r2.w);
        r2.w = r2.w * cb3[7].y;
        r2.w = exp(r2.w);
        r2.w = r2.w * cb3[7].x;
        r3.xyz = r3.xyz * r2.w;

        r6.xyz = r1.w * r6.xyz - r3.xyz;
        r7.xyz = cb3[1].w * r6.xyz + r3.xyz;
    }

    // [138..140]
    r1.w = rsqrt(dot(i.v2, i.v2));
    r3.xyz = r1.w * i.v2;

    // [141]
    r2.xyz = r2.xyz * float3(0.96f, 0.96f, 0.96f);

    // [142..146]
    r0.xyz = r1.xyz * r0.w + cb2[0].xyz;
    r0.w = dot(r0.xyz, r0.xyz);
    r0.w = max(r0.w, 0.001f);
    r0.w = rsqrt(r0.w);
    r0.xyz = r0.w * r0.xyz;

    // [147..151]
    r0.w = dot(r3.xyz, r1.xyz);
    r1.x = saturate(dot(r3.xyz, cb2[0].xyz));
    r0.x = saturate(dot(cb2[0].xyz, r0.xyz));
    r0.y = 2.0f * r0.x * r0.x - 0.5f;   // [150] dp2 r0.y, r0.xxxx, r0.xxxx = 2*x^2，不是 x^2

    // [152..156]
    r0.z = 1.0f - r1.x;
    r1.y = r0.z * r0.z;
    r1.y = r1.y * r1.y;
    r0.z = r0.z * r1.y;
    r0.z = r0.y * r0.z + 1.0f;

    // [157..162]
    r1.y = 1.0f - abs(r0.w);
    r1.z = r1.y * r1.y;
    r1.z = r1.z * r1.z;
    r1.y = r1.y * r1.z;
    r0.y = r0.y * r1.y + 1.0f;
    r0.y = r0.y * r0.z;

    // [163..166]
    r0.z = abs(r0.w) + r1.x;
    r0.z = r0.z + 1e-05f;
    r0.z = 0.5f / r0.z;
    r0.z = r0.z * 1.0f;

    // [167] 掩码 yz ← yyzy
    r0.y = r1.x * r0.y;
    r0.z = r1.x * r0.z;

    // [168..169]
    r1.x = r4.x * r0.y + r5.x;
    r1.z = r4.y * r0.y + r5.y;
    r1.w = r4.z * r0.y + r5.z;
    // DXBC 的源全在写之前读：先用临时量保住 r0.z，否则第 2、3 行会读到已被改写的值
    float zo = r0.z;
    r0.y = r4.x * zo;
    r0.z = r4.y * zo;
    r0.w = r4.z * zo;

    // [170..174]
    r0.x = 1.0f - r0.x;
    r2.w = r0.x * r0.x;
    r2.w = r2.w * r2.w;
    r0.x = r0.x * r2.w;
    r0.x = r0.x * 0.96f + 0.04f;

    // [175..176]
    r0.xyz = r0.x * r0.yzw;
    r0.xyz = r2.xyz * float3(r1.x, r1.z, r1.w) + r0.xyz;

    // [177..179] 附加色 × 0.5，掩码 .xzw 按位号
    float3 add = float3(r7.x * 0.5f, r7.y * 0.5f, r7.z * 0.5f);
    float wadd = r1.y * 2.23517e-08f + 0.04f;
    r0.xyz = add * wadd + r0.xyz;

    r0.w = 1.0f;
    return r0;
}
