// Grass / FORWARD / Vertex / 对象矩阵进 cb2 版 —— 逐条对应 Evidence/disasm/Grass/Grass.p0.28.asm（54 条）
// 与 p0.24 的差别：四行常量加权的结果被塞进 **o1.zw**（UV 的高两分量），o4 反而清零。
// 只取 cb0[4..7] 的 .x/.y 两个分量（[41..44] 的 swizzle 是 .xyxx / .xxxy）。
//
// 这一族（p0.24–p0.28）是整个 Grass VS 里**绑定最不同**的一支，逐项对照才不抄错：
//   对象→世界（O2W）四行 + 法线三行 = cb2[0..3] / cb2[4..6]（cb2 只声明 7 行）
//   视图投影                           = cb3[17..20]
//   风参数（tiling/timescale/amount）  = cb0[8].xyz
//   纹理 ST                            = cb0[12].xyzw
//   o1.zw 的内容                      = cb0[4..7] 的 x/y 两分量按世界坐标分量线性加权
//   o4                                = 常量 0
//
// 【证据不足，语义不实现】关于 o4：`[48..51]` 是
//   o4 = cb0[4]·r0.x + cb0[5]·r0.y + cb0[6]·r0.z + cb0[7]·r0.w
// 这是"四行常量按顶点世界坐标的四个分量线性加权"，不是 p0.0 的球谐（没有 x²−y² 项、没有 dp4）。
// 这四行的名字/归属在现有证据里查不到（cb0 的 m_CommonParameters 只给出行数，没有语义），
// 所以这里只按行号 `_UnkRow4.._UnkRow7` 使用，不编造名字、不假定它是雾或环境光。
// 结构上是 1:1 复刻，语义待运行帧 dump 或 shader 变体编译期宏证据来定名。

cbuffer Globals : register(b0)          // 13 行
{
    float4 g_row0; float4 g_row1; float4 g_row2; float4 g_row3;
    float4 _UnkRow4;   // 【证据不足】只被 [49] 当线性权重用
    float4 _UnkRow5;   // 【证据不足】[48]
    float4 _UnkRow6;   // 【证据不足】[50]
    float4 _UnkRow7;   // 【证据不足】[51]
    float  _WindTiling;   // row8.x
    float  _TimeScale;    // row8.y
    float  _WindAmount;   // row8.z
    float  g_row8w;
    float4 g_row9; float4 g_row10; float4 g_row11;
    float4 _texcoord_ST;  // row12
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
    float4 uv0        : TEXCOORD0;    // o1（o1.zw 装四行线性加权结果）
    float3 normal     : TEXCOORD1;    // o2
    float3 worldPos   : TEXCOORD2;    // o3
    float4 o4         : TEXCOORD3;    // o4（本变体清零）
};

VSOut main(VSIn v)
{
    VSOut o;
    float4 r0 = 0, r1 = 0, r2 = 0;

    // [17..20] 对象 x/z 投影（源矩阵在 cb2[0..3]）
    r0.x = v.position.y * _ObjectToWorld1.x;
    r0.y = v.position.y * _ObjectToWorld1.z;
    r0.x = _ObjectToWorld0.x * v.position.x + r0.x;
    r0.y = _ObjectToWorld0.z * v.position.x + r0.y;
    r0.x = _ObjectToWorld2.x * v.position.z + r0.x;
    r0.y = _ObjectToWorld2.z * v.position.z + r0.y;
    r0.x = _ObjectToWorld3.x * v.position.w + r0.x;
    r0.y = _ObjectToWorld3.z * v.position.w + r0.y;

    // [21..24] 风相位；风参数在 cb0[8]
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

    // [29][30] 位移量乘顶点色 .x 与 _WindAmount
    r0.x = r1.x * v.color.x * _WindAmount + v.position.x;
    r0.y = r1.y * v.color.x * _WindAmount + v.position.y;
    r0.z = r1.z * v.color.x * _WindAmount + v.position.z;

    // [31..34] O2W × 位移后位置（cb2[0..3]）
    r1 = r0.y * _ObjectToWorld1;
    r1 = _ObjectToWorld0 * r0.x + r1;
    r0 = _ObjectToWorld2 * r0.z + r1;
    r1 = r0 + _ObjectToWorld3;

    // [35..38] VP（cb3[17..20]）
    r2 = r1.y * _unity_MatrixVP1;
    r2 = _unity_MatrixVP0 * r1.x + r2;
    r2 = _unity_MatrixVP2 * r1.z + r2;
    o.svPosition = _unity_MatrixVP3 * r1.w + r2;

    // [39] UV；ST 在 cb0[12]
    o.uv0.x = v.uv0.x * _texcoord_ST.x + _texcoord_ST.z;
    o.uv0.y = v.uv0.y * _texcoord_ST.y + _texcoord_ST.w;
    // o1.zw 在 [44] 之后才写，见文件尾

    // [40..45] 法线（cb2[4..6]），归一化后直接写 o2
    r1.x = dot(v.normal.xyz, _Normal0.xyz);
    r1.y = dot(v.normal.xyz, _Normal1.xyz);
    r1.z = dot(v.normal.xyz, _Normal2.xyz);
    r1.w = dot(r1.xyz, r1.xyz);
    r1.w = 1.0f / sqrt(r1.w);
    o.normal = r1.xyz * r1.w;

    // [39]' mad r1.xyzw, cb2[3].xyzw, v0.wwww, r0.xyzw —— 整四分量（o1.zw 的加权要用 w）
    r1 = _ObjectToWorld3 * v.position.w + r0;
    // [40] o3 = cb2[3].xyz × 原 v0.w + r0.xyz
    o.worldPos.x = _ObjectToWorld3.x * v.position.w + r0.x;
    o.worldPos.y = _ObjectToWorld3.y * v.position.w + r0.y;
    o.worldPos.z = _ObjectToWorld3.z * v.position.w + r0.z;

    // [41..44] 只需 .x/.y 两个分量：r0.xy = cb0[4..7] 加权（swizzle 照抄）
    r0.x = r1.y * _UnkRow5.x;      // [41] cb0[5].xyxx
    r0.y = r1.y * _UnkRow5.y;
    r0.x = _UnkRow4.x * r1.x + r0.x;   // [42] cb0[4].xyxx
    r0.y = _UnkRow4.y * r1.x + r0.y;
    r0.x = _UnkRow6.x * r1.z + r0.x;   // [43] cb0[6].xyxx
    r0.y = _UnkRow6.y * r1.z + r0.y;
    o.uv0.z = _UnkRow7.x * r1.w + r0.x; // [44] cb0[7].xxxy
    o.uv0.w = _UnkRow7.y * r1.w + r0.y;
    // [52] mov o4.xyzw, (0,0,0,0)
    o.o4 = 0;
    return o;
}
