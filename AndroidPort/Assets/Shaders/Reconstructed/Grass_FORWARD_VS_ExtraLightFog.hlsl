// Grass / FORWARD / Vertex —— 逐条对应 Evidence/disasm/Grass/Grass.p0.6.asm（84 条指令）
// p0.6 = p0.4 的"额外 4 盏点光" + p0.2 的"屏幕雾块"，两处叠加：
//   [40] 裁剪坐标留在 r1（[41] 再 mov o0），于是雾块 [79..83] 读的 r1 是完整裁剪坐标；
//   [42..47] 法线因此改落 r2，额外光源块用 r2 作法线。
// rsq（[61]）是标量指令：只取 .x 的倒数平方根再广播，4 盏灯共用同一个 |d| —— 原 shader 行为，照抄。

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
    float4 _FogParams;    // row5，本变体只取 .x
};

cbuffer UnityLighting : register(b2)    // 46 行
{
    float4 l_row0; float4 l_row1; float4 l_row2;
    float4 _ExtraLightPosX;    // row3
    float4 _ExtraLightPosY;    // row4
    float4 _ExtraLightPosZ;    // row5
    float4 _ExtraLightAttenK;  // row6
    float4 _ExtraLightCol0;    // row7
    float4 _ExtraLightCol1;    // row8
    float4 _ExtraLightCol2;    // row9
    float4 _ExtraLightCol3;    // row10
    float4 l_row11; float4 l_row12; float4 l_row13; float4 l_row14; float4 l_row15;
    float4 l_row16; float4 l_row17; float4 l_row18; float4 l_row19;
    float4 l_row20; float4 l_row21; float4 l_row22; float4 l_row23;
    float4 l_row24; float4 l_row25; float4 l_row26; float4 l_row27;
    float4 l_row28; float4 l_row29; float4 l_row30; float4 l_row31;
    float4 l_row32; float4 l_row33; float4 l_row34; float4 l_row35;
    float4 l_row36; float4 l_row37; float4 l_row38; float4 l_row39;
    float4 l_row40; float4 l_row41;
    float4 _SH0; float4 _SH1; float4 _SH2; float4 _SH3;   // row42..45
};

cbuffer UnityPerDraw : register(b3)     // cb3[7]
{
    float4 u_ObjectToWorld0; float4 u_ObjectToWorld1; float4 u_ObjectToWorld2; float4 u_ObjectToWorld3;
    float4 u_NormalRow0;     float4 u_NormalRow1;     float4 u_NormalRow2;
};

cbuffer UnityPerFrame : register(b4)    // cb4[21]
{
    float4 f_row0; float4 f_row1; float4 f_row2; float4 f_row3;
    float4 f_row4; float4 f_row5; float4 f_row6; float4 f_row7;
    float4 f_row8; float4 f_row9; float4 f_row10; float4 f_row11;
    float4 f_row12; float4 f_row13; float4 f_row14; float4 f_row15;
    float4 f_row16;
    float4 _unity_MatrixVP0;  // row17
    float4 _unity_MatrixVP1;  // row18
    float4 _unity_MatrixVP2;  // row19
    float4 _unity_MatrixVP3;  // row20
};

Texture2D<float4> _Texture0 : register(t0);
SamplerState _s0 : register(s0);

struct VSIn
{
    float4 position : POSITION;
    float4 normal   : NORMAL;
    float4 uv0      : TEXCOORD0;
    float4 color    : COLOR;
};

struct VSOut
{
    float4 svPosition : SV_Position;
    float2 uv0        : TEXCOORD0;
    float3 normal     : TEXCOORD1;
    float3 worldPos   : TEXCOORD2;
    float3 shAmbient  : TEXCOORD3;
    float4 v5         : TEXCOORD5;
};

VSOut main(VSIn v)
{
    VSOut o;
    float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;

    // [18..21]
    r0.x = v.position.y * u_ObjectToWorld1.x;
    r0.y = v.position.y * u_ObjectToWorld1.z;
    r0.x = u_ObjectToWorld0.x * v.position.x + r0.x;
    r0.y = u_ObjectToWorld0.z * v.position.x + r0.y;
    r0.x = u_ObjectToWorld2.x * v.position.z + r0.x;
    r0.y = u_ObjectToWorld2.z * v.position.z + r0.y;
    r0.x = u_ObjectToWorld3.x * v.position.w + r0.x;
    r0.y = u_ObjectToWorld3.z * v.position.w + r0.y;

    // [22..25]
    r0.z = r0.x * _WindTiling;
    r0.w = r0.y * _WindTiling;
    r1.x = _TimeScale * _Time.y;
    r0.z = r1.x * 1.2 + r0.z;
    r0.w = r1.x * 1.2 + r0.w;
    r0.x = r0.x * _WindTiling + r1.x;
    r0.y = r0.y * _WindTiling + r1.x;

    // [26][27] LOD 语义【待验证】
    r1 = _Texture0.SampleLevel(_s0, r0.xy, 0.0);
    r0 = _Texture0.SampleLevel(_s0, r0.zw, 0.0);
    r1.z = r0.x;
    r1.y = 0.0f;

    // [30][31]
    r0.x = r1.x * v.color.x * _WindAmount + v.position.x;
    r0.y = r1.y * v.color.x * _WindAmount + v.position.y;
    r0.z = r1.z * v.color.x * _WindAmount + v.position.z;

    // [32..35]
    r1 = r0.y * u_ObjectToWorld1;
    r1 = u_ObjectToWorld0 * r0.x + r1;
    r0 = u_ObjectToWorld2 * r0.z + r1;
    r1 = r0 + u_ObjectToWorld3;

    // [36] 平移项乘原 v0.w
    r0.x = u_ObjectToWorld3.x * v.position.w + r0.x;
    r0.y = u_ObjectToWorld3.y * v.position.w + r0.y;
    r0.z = u_ObjectToWorld3.z * v.position.w + r0.z;

    // [37..41] VP；裁剪坐标**留在 r1**，雾块要用完整四分量
    r2 = r1.y * _unity_MatrixVP1;
    r2 = _unity_MatrixVP0 * r1.x + r2;
    r2 = _unity_MatrixVP2 * r1.z + r2;
    r1 = _unity_MatrixVP3 * r1.w + r2;
    o.svPosition = r1;

    // [42] UV
    o.uv0.x = v.uv0.x * _texcoord_ST.x + _texcoord_ST.z;
    o.uv0.y = v.uv0.y * _texcoord_ST.y + _texcoord_ST.w;

    // [43..49] 法线落 r2
    r2.x = dot(v.normal.xyz, u_NormalRow0.xyz);
    r2.y = dot(v.normal.xyz, u_NormalRow1.xyz);
    r2.z = dot(v.normal.xyz, u_NormalRow2.xyz);
    r0.w = dot(r2.xyz, r2.xyz);
    r0.w = 1.0f / sqrt(r0.w);
    r2.x *= r0.w; r2.y *= r0.w; r2.z *= r0.w;
    o.normal = r2.xyz;
    // [50] o3 = r0（世界坐标中间量）
    o.worldPos = r0.xyz;

    // ---- [51..70] 额外 4 盏点光（SIMD 分量并行） ----
    r3 = _ExtraLightPosX - r0.x;
    r4 = _ExtraLightPosY - r0.y;
    r0 = _ExtraLightPosZ - r0.z;
    r5 = r4 * r2.y;
    r4 = r4 * r4;
    r4 = r3 * r3 + r4;
    r3 = r3 * r2.x + r5;
    r3 = r0 * r2.z + r3;                     // dot(d, n)
    r0 = r0 * r0 + r4;                       // d²
    r0 = max(r0, float4(1e-06f, 1e-06f, 1e-06f, 1e-06f));
    // [61] rsq 标量：只吃 .x，广播四分量
    float invLen = 1.0f / sqrt(r0.x);
    r4 = float4(invLen, invLen, invLen, invLen);
    r0 = r0 * _ExtraLightAttenK + float4(1, 1, 1, 1);
    r0 = 1.0f / r0;
    r3 = r3 * r4;
    r3 = max(r3, float4(0, 0, 0, 0));
    r0 = r0 * r3;
    // [67..70]
    r3.xyz = _ExtraLightCol1.xyz * r0.y;
    r3.xyz = _ExtraLightCol0.xyz * r0.x + r3.xyz;
    r0.xyz = _ExtraLightCol2.xyz * r0.z + r3.xyz;
    r0.xyz = _ExtraLightCol3.xyz * r0.w + r0.xyz;

    // [71..77] 球谐（法线在 r2）
    r0.w = r2.y * r2.y;
    r0.w = r2.x * r2.x - r0.w;
    r2 = float4(r2.y * r2.x, r2.z * r2.y, r2.z * r2.z, r2.x * r2.z);
    r3.x = dot(_SH0, r2);
    r3.y = dot(_SH1, r2);
    r3.z = dot(_SH2, r2);
    r2.xyz = _SH3.xyz * r0.w + r3.xyz;
    // [78]
    o.shAmbient = r0.xyz + r2.xyz;

    // ---- [79..83] 屏幕雾，源是 r1 = 完整裁剪坐标 ----
    // [79] mul r0.x, r1.y, cb1[5].x
    r0.x = r1.y * _FogParams.x;
    // [80] mul r0.w, r0.x, (0.5)
    r0.w = r0.x * 0.5f;
    // [81] mul r0.xz, r1.xxwx, (0.5, 0, 0.5, 0) → r0.x=r1.x*0.5, r0.z=r1.w*0.5
    r0.x = r1.x * 0.5f;
    r0.z = r1.w * 0.5f;
    // [82] mov o5.zw, r1.zzzw
    o.v5.z = r1.z;
    o.v5.w = r1.w;   // 注意 asm 是 r1.zzzw，w 分量取 w
    // [83] add o5.xy, r0.zzzz, r0.xwxx
    o.v5.x = r0.z + r0.x;
    o.v5.y = r0.z + r0.w;
    return o;
}
