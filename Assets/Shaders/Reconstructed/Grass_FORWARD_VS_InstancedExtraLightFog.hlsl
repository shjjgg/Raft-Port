// Grass / FORWARD / Vertex / INSTANCED + EXTRA LIGHT + FOG —— 逐条对应 Evidence/disasm/Grass/Grass.p0.14.asm（92 条）
//
// = p0.8（每实例 cb5 矩阵栈、VP 在 cb3[17..20]、实例基址 cb4[0].x）
// + p0.4 的"额外 4 盏点光"块（[56..84]）
// + p0.2 的屏幕雾块（[85..89]）——所以裁剪坐标留在 r2（[47] mov o0），雾块读 r2。
// 额外光源块吃的世界坐标是 r0（[42] 用 cb5[idx+3].xyz × 原 v0.w 算出来的那份），法线是 r1。
// [66] rsq 是标量指令：只取第 0 盏灯的 d² 开方后广播，4 盏灯共用一个 |d| —— 原 shader 行为，照抄。

cbuffer Globals : register(b0)          // 9 行
{
    float4 g_row0; float4 g_row1; float4 g_row2; float4 g_row3;
    float  _WindTiling;   // row4.x
    float  _TimeScale;    // row4.y
    float  _WindAmount;   // row4.z
    float  g_row4w;
    float4 g_row5; float4 g_row6; float4 g_row7;
    float4 _texcoord_ST;  // row8
};

cbuffer UnityPerCamera : register(b1)   // dcl cb1[6]：雾块用 row5.x
{
    float4 _Time;         // row0
    float4 c_row1; float4 c_row2; float4 c_row3; float4 c_row4;
    float4 _FogParams;    // row5，只取 .x
};

cbuffer UnityLighting : register(b2)    // 46 行：额外光源 3..10，球谐 42..45
{
    float4 l_row0; float4 l_row1; float4 l_row2;
    float4 _ExtraLightPosX;    // 3
    float4 _ExtraLightPosY;    // 4
    float4 _ExtraLightPosZ;    // 5
    float4 _ExtraLightAttenK;  // 6
    float4 _ExtraLightCol0;    // 7
    float4 _ExtraLightCol1;    // 8
    float4 _ExtraLightCol2;    // 9
    float4 _ExtraLightCol3;    // 10
    float4 l_row11; float4 l_row12; float4 l_row13; float4 l_row14; float4 l_row15;
    float4 l_row16; float4 l_row17; float4 l_row18; float4 l_row19;
    float4 l_row20; float4 l_row21; float4 l_row22; float4 l_row23;
    float4 l_row24; float4 l_row25; float4 l_row26; float4 l_row27;
    float4 l_row28; float4 l_row29; float4 l_row30; float4 l_row31;
    float4 l_row32; float4 l_row33; float4 l_row34; float4 l_row35;
    float4 l_row36; float4 l_row37; float4 l_row38; float4 l_row39;
    float4 l_row40; float4 l_row41;
    float4 _SH0;  // 42
    float4 _SH1;  // 43
    float4 _SH2;  // 44
    float4 _SH3;  // 45
};

cbuffer UnityPerDraw : register(b3)     // 21 行；只用到 [17..20]（VP）
{
    float4 d_row0; float4 d_row1; float4 d_row2; float4 d_row3;
    float4 d_row4; float4 d_row5; float4 d_row6; float4 d_row7;
    float4 d_row8; float4 d_row9; float4 d_row10; float4 d_row11;
    float4 d_row12; float4 d_row13; float4 d_row14; float4 d_row15;
    float4 d_row16;
    float4 _unity_MatrixVP0;  // 17
    float4 _unity_MatrixVP1;  // 18
    float4 _unity_MatrixVP2;  // 19
    float4 _unity_MatrixVP3;  // 20
};

cbuffer UnityPerFrame : register(b4)    // 1 行
{
    float4 f_row0;    // 只用到 .x：实例索引基址
};

cbuffer UnityPerDrawInstanced : register(b5)   // 15 行：每实例 8 行步长
{
    float4 u_InstRows[15];
};

Texture2D<float4> _Texture0 : register(t0);
SamplerState _s0 : register(s0);

struct VSIn
{
    float4 position : POSITION;
    float4 normal   : NORMAL;
    float4 uv0      : TEXCOORD0;
    float4 color    : COLOR;
    uint   instID   : SV_InstanceID;
};

struct VSOut
{
    float4 svPosition : SV_Position;
    float2 uv0        : TEXCOORD0;
    float3 normal     : TEXCOORD1;
    float3 worldPos   : TEXCOORD2;
    float3 shAmbient  : TEXCOORD3;
    float4 v5         : TEXCOORD5;
    float  instID     : TEXCOORD6;
};

VSOut main(VSIn v)
{
    VSOut o;
    float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;

    // [21][22]
    r0.y = 0.0f;
    r0.w = _TimeScale * _Time.y;
    // [23][24] 实例索引
    uint idx = v.instID + asuint(f_row0.x);
    idx <<= 3;
    r1.x = (float)idx;

    // [25..28] 世界 x/z
    r1.y = v.position.y * u_InstRows[idx + 1].x;
    r1.z = v.position.y * u_InstRows[idx + 1].z;
    r1.y = u_InstRows[idx + 0].x * v.position.x + r1.y;
    r1.z = u_InstRows[idx + 0].z * v.position.x + r1.z;
    r1.y = u_InstRows[idx + 2].x * v.position.z + r1.y;
    r1.z = u_InstRows[idx + 2].z * v.position.z + r1.z;
    r1.y = u_InstRows[idx + 3].x * v.position.w + r1.y;
    r1.z = u_InstRows[idx + 3].z * v.position.w + r1.z;

    // [29..31]
    r2.x = r1.y * _WindTiling;
    r2.y = r1.z * _WindTiling;
    r1.y = r1.y * _WindTiling + r0.w;
    r1.z = r1.z * _WindTiling + r0.w;
    r2.x = r0.w * 1.2 + r2.x;
    r2.y = r0.w * 1.2 + r2.y;

    // [32..35] 两次采样，LOD 语义【待验证】
    r2 = _Texture0.SampleLevel(_s0, r2.xy, 0.0);
    r0.z = r2.x;
    r2 = _Texture0.SampleLevel(_s0, r1.yz, 0.0);
    r0.x = r2.x;

    // [36][37]
    r0.x = r0.x * v.color.x * _WindAmount + v.position.x;
    r0.y = r0.y * v.color.x * _WindAmount + v.position.y;
    r0.z = r0.z * v.color.x * _WindAmount + v.position.z;

    // [38..42] 每实例 O2W
    r2 = r0.y * u_InstRows[idx + 1];
    r2 = u_InstRows[idx + 0] * r0.x + r2;
    r0 = u_InstRows[idx + 2] * r0.z + r2;
    r2 = r0 + u_InstRows[idx + 3];
    // [42] o3/world 用平移行 .xyz × 原 v0.w（dest 是 r0.xyz）
    r0.x = u_InstRows[idx + 3].x * v.position.w + r0.x;
    r0.y = u_InstRows[idx + 3].y * v.position.w + r0.y;
    r0.z = u_InstRows[idx + 3].z * v.position.w + r0.z;

    // [43..46] VP（cb3[17..20]），源是 r2
    r3 = r2.y * _unity_MatrixVP1;
    r3 = _unity_MatrixVP0 * r2.x + r3;
    r3 = _unity_MatrixVP2 * r2.z + r3;
    r2 = _unity_MatrixVP3 * r2.w + r3;   // [46] dest 是 r2，雾块要用完整裁剪坐标
    o.svPosition = r2;

    // [47] UV
    o.uv0.x = v.uv0.x * _texcoord_ST.x + _texcoord_ST.z;
    o.uv0.y = v.uv0.y * _texcoord_ST.y + _texcoord_ST.w;

    // [48..53] 法线（每实例 cb5[idx+4..6]）归一化进 r1
    r2.x = dot(v.normal.xyz, u_InstRows[idx + 4].xyz);
    r2.y = dot(v.normal.xyz, u_InstRows[idx + 5].xyz);
    r2.z = dot(v.normal.xyz, u_InstRows[idx + 6].xyz);
    r0.w = dot(r2.xyz, r2.xyz);
    r0.w = 1.0f / sqrt(r0.w);
    r1.x = r2.x * r0.w;
    r1.y = r2.y * r0.w;
    r1.z = r2.z * r0.w;
    // [54][55]
    o.normal = r1.xyz;
    o.worldPos = r0.xyz;

    // ---- [56..75] 额外 4 盏点光 ----
    r2 = _ExtraLightPosX - r0.x;
    r3 = _ExtraLightPosY - r0.y;
    r0 = _ExtraLightPosZ - r0.z;
    r4 = r3 * r1.y;
    r3 = r3 * r3;
    r3 = r2 * r2 + r3;
    r2 = r2 * r1.x + r4;
    r2 = r0 * r1.z + r2;                     // dot(d, n)
    r0 = r0 * r0 + r3;                       // d²
    r0 = max(r0, float4(1e-06f, 1e-06f, 1e-06f, 1e-06f));
    // [66] rsq 标量：只吃 .x 广播
    float invLen = 1.0f / sqrt(r0.x);
    r3 = float4(invLen, invLen, invLen, invLen);
    r0 = r0 * _ExtraLightAttenK + float4(1, 1, 1, 1);
    r0 = 1.0f / r0;
    r2 = r2 * r3;
    r2 = max(r2, float4(0, 0, 0, 0));
    r0 = r0 * r2;
    // [72..75]
    r2.xyz = _ExtraLightCol1.xyz * r0.y;
    r2.xyz = _ExtraLightCol0.xyz * r0.x + r2.xyz;
    r0.xyz = _ExtraLightCol2.xyz * r0.z + r2.xyz;
    r0.xyz = _ExtraLightCol3.xyz * r0.w + r0.xyz;

    // [76..82] 球谐（r1 = 法线）
    r0.w = r1.y * r1.y;
    r0.w = r1.x * r1.x - r0.w;
    r1 = float4(r1.y * r1.x, r1.z * r1.y, r1.z * r1.z, r1.x * r1.z);
    r2.x = dot(_SH0, r1);
    r2.y = dot(_SH1, r1);
    r2.z = dot(_SH2, r1);
    r1.xyz = _SH3.xyz * r0.w + r2.xyz;
    // [83]
    o.shAmbient = r0.xyz + r1.xyz;

    // ---- [85..89] 屏幕雾，源是 r2 = 完整裁剪坐标 ----
    // [85] mul r0.x, r2.y, cb1[5].x
    // [86] mul r0.w, r0.x, (0.5)
    // [87] mul r0.xz, r2.xxwx, (0.5,0,0.5,0) —— dest.z ← 源第 3 分量 = r2.w
    float fogY = r2.y * _FogParams.x;
    o.v5.z = r2.z;
    o.v5.w = r2.w;
    o.v5.x = r2.w * 0.5f + r2.x * 0.5f;
    o.v5.y = r2.w * 0.5f + fogY * 0.5f;
    // [90] mov o6.x, v8.x
    o.instID = (float)v.instID;
    return o;
}
