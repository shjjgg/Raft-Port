// Grass / FORWARD / Vertex / 对象矩阵进 cb2 版（最简支）—— 逐条对应 Evidence/disasm/Grass/Grass.p0.25.asm（48 条）
//
// 这一族（p0.24–p0.28）的绑定与 p0.0 完全不同，本变体是其中最短的一支：
//   对象→世界 + 法线   = cb2[0..3] / cb2[4..6]（cb2 只声明 7 行）
//   视图投影           = cb3[17..20]
//   风参数             = **cb0[4]**.xyz（不是 p0.24 的 cb0[8]）
//   纹理 ST            = cb0[8].xyzw
//   o4                 = 常量 0（[46] mov o4.xyzw, 0），没有 o5
//
// 坑：这一族里"风在哪一行"逐变体不同——p0.24 在 cb0[8]、p0.25 在 cb0[4]。
// 照抄 p0.24 的行号会让风相位与 UV 一起错，且编译照样通过。

cbuffer Globals : register(b0)          // 9 行
{
    float4 g_row0; float4 g_row1; float4 g_row2; float4 g_row3;
    float  _WindTiling;   // row4.x
    float  _TimeScale;    // row4.y
    float  _WindAmount;   // row4.z
    float  g_row4w;
    float4 g_row5; float4 g_row6; float4 g_row7;
    float4 _texcoord_ST;  // row8：乘 .x/.y，加 .z/.w
};

cbuffer UnityPerCamera : register(b1)
{
    float4 _Time;   // [22] 取 row0.y
};

cbuffer UnityPerDraw : register(b2)     // 7 行：对象矩阵与法线都在这里
{
    float4 _ObjectToWorld0;  // 0
    float4 _ObjectToWorld1;  // 1
    float4 _ObjectToWorld2;  // 2
    float4 _ObjectToWorld3;  // 3
    float4 _Normal0;         // 4
    float4 _Normal1;         // 5
    float4 _Normal2;         // 6
};

cbuffer UnityPerFrame : register(b3)    // 21 行；VP 在 17..20
{
    float4 f_row0; float4 f_row1; float4 f_row2; float4 f_row3;
    float4 f_row4; float4 f_row5; float4 f_row6; float4 f_row7;
    float4 f_row8; float4 f_row9; float4 f_row10; float4 f_row11;
    float4 f_row12; float4 f_row13; float4 f_row14; float4 f_row15;
    float4 f_row16;
    float4 _unity_MatrixVP0;  // 17
    float4 _unity_MatrixVP1;  // 18
    float4 _unity_MatrixVP2;  // 19
    float4 _unity_MatrixVP3;  // 20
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
    float4 svPosition : SV_Position;  // o0
    float2 uv0        : TEXCOORD0;    // o1
    float3 normal     : TEXCOORD1;    // o2
    float3 worldPos   : TEXCOORD2;    // o3
    float4 o4         : TEXCOORD3;    // o4（本变体恒 0）
};

VSOut main(VSIn v)
{
    VSOut o;
    float4 r0 = 0, r1 = 0;

    // [16..19] 对象 x/z 投影（矩阵在 cb2[0..3]）
    r0.x = v.position.y * _ObjectToWorld1.x;
    r0.y = v.position.y * _ObjectToWorld1.z;
    r0.x = _ObjectToWorld0.x * v.position.x + r0.x;
    r0.y = _ObjectToWorld0.z * v.position.x + r0.y;
    r0.x = _ObjectToWorld2.x * v.position.z + r0.x;
    r0.y = _ObjectToWorld2.z * v.position.z + r0.y;
    r0.x = _ObjectToWorld3.x * v.position.w + r0.x;
    r0.y = _ObjectToWorld3.z * v.position.w + r0.y;

    // [21..24] 风相位：风参数在 cb0[4]
    r0.z = r0.x * _WindTiling;
    r0.w = r0.y * _WindTiling;
    r1.x = _TimeScale * _Time.y;
    r0.z = r1.x * 1.2 + r0.z;
    r0.w = r1.x * 1.2 + r0.w;
    r0.x = r0.x * _WindTiling + r1.x;
    r0.y = r0.y * _WindTiling + r1.x;

    // [25][26] 两次采样；LOD 语义【待验证】
    r1 = _Texture0.SampleLevel(_s0, r0.xy, 0.0);
    r0 = _Texture0.SampleLevel(_s0, r0.zw, 0.0);
    r1.z = r0.x;
    r1.y = 0.0f;

    // [29][30] 位移量乘顶点色 .x 与 _WindAmount，回到对象空间
    r0.x = r1.x * v.color.x * _WindAmount + v.position.x;
    r0.y = r1.y * v.color.x * _WindAmount + v.position.y;
    r0.z = r1.z * v.color.x * _WindAmount + v.position.z;

    // [31..33] O2W × 位移后位置；[34] o3 用平移行 .xyz × 原 v0.w
    r1 = r0.y * _ObjectToWorld1;
    r1 = _ObjectToWorld0 * r0.x + r1;
    r0 = _ObjectToWorld2 * r0.z + r1;
    r1 = r0 + _ObjectToWorld3;
    o.worldPos.x = _ObjectToWorld3.x * v.position.w + r0.x;
    o.worldPos.y = _ObjectToWorld3.y * v.position.w + r0.y;
    o.worldPos.z = _ObjectToWorld3.z * v.position.w + r0.z;

    // [35..38] VP（cb3[17..20]）
    r0 = r1.y * _unity_MatrixVP1;
    r0 = _unity_MatrixVP0 * r1.x + r0;
    r0 = _unity_MatrixVP2 * r1.z + r0;
    o.svPosition = _unity_MatrixVP3 * r1.w + r0;

    // [39] UV：ST 在 cb0[8]
    o.uv0.x = v.uv0.x * _texcoord_ST.x + _texcoord_ST.z;
    o.uv0.y = v.uv0.y * _texcoord_ST.y + _texcoord_ST.w;

    // [40..45] 法线（cb2[4..6]）
    r0.x = dot(v.normal.xyz, _Normal0.xyz);
    r0.y = dot(v.normal.xyz, _Normal1.xyz);
    r0.z = dot(v.normal.xyz, _Normal2.xyz);
    r0.w = dot(r0.xyz, r0.xyz);
    r0.w = 1.0f / sqrt(r0.w);
    o.normal = r0.xyz * r0.w;

    // [46] mov o4.xyzw, (0,0,0,0)
    o.o4 = 0;
    return o;
}
