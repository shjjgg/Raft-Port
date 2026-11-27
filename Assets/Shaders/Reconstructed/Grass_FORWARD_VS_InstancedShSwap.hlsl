// Grass / FORWARD / Vertex / INSTANCED + SH 槽位互换 —— 逐条对应 Evidence/disasm/Grass/Grass.p0.40.asm（与 p0.38 逐 dword 相同，两个变体同一份程序）
//
// 本变体与 p0.8 的唯一差别：o4 声明为 xyzw 并被清零，球谐改写到 o5.xyz（p0.8 里 o4 装球谐、o5 清零）。
// 数学与 p0.8 完全一致，因此矩阵栈/实例索引/额外纹理采样全部沿用 p0.8 的结论。
// TEXCOORD 序号仅为寄存器位次，未与 subshader 的 input layout 对齐【待验证】。
//
// 与 p0.0 的差别（全部由指令流读出，非推测）：
//   1) 对象矩阵与法线矩阵不在 cb3，而在 **cb5 的每实例数组**：cb5[r1.x + 0..3] 是 O2W 四行、
//      cb5[r1.x + 4..6] 是法线三行；cb5 只声明 15 行（两实例 × 8 行步长 + 7 行占用）。
//   2) 索引 r1.x = (实例ID + cb4[0].x) << 3（[23] iadd、[24] ishl，步长 8 行）。
//   3) 视图投影仍在 cb3，但**搬到了 cb3[17..20]**（cb3 声明 21 行），不是 cb4。
//   4) 多出一个输出 o6.x = 实例ID 原样带出（[63]）。
//   5) 采样相位没有 1.2 的直接立即数乘法在 r0.w 上，而是靠 mad 的立即数 (1.2,1.2)（[31]）。
//
// 【待验证】cb4[0].x 与实例ID 走的是整数位模式（iadd/ishl 对浮点寄存器做整数运算）。
//   这里按 asuint 位模式实现；若运行时该字段实际是"浮点值语义"，[23]/[24] 结果就会不同，
//   必须先 dump 一帧 cb4[0].x 才能定论。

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

cbuffer UnityPerCamera : register(b1)   // 1 行
{
    float4 _Time;
};

cbuffer UnityLighting : register(b2)    // 46 行，[42..45] 球谐
{
    float4 l_row0; float4 l_row1; float4 l_row2; float4 l_row3;
    float4 l_row4; float4 l_row5; float4 l_row6; float4 l_row7;
    float4 l_row8; float4 l_row9; float4 l_row10; float4 l_row11;
    float4 l_row12; float4 l_row13; float4 l_row14; float4 l_row15;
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

cbuffer UnityPerDraw : register(b3)     // 21 行；只用到 [17..20]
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

cbuffer UnityPerDrawInstanced : register(b5)   // 15 行：每实例 8 行步长，占用 0..6
{
    float4 u_InstRows[15];
};

Texture2D<float4> _Texture0 : register(t0);
SamplerState _s0 : register(s0);

struct VSIn
{
    float4 position : POSITION;      // v0
    float4 normal   : NORMAL;        // v2
    float4 uv0      : TEXCOORD0;     // v3
    float4 color    : COLOR;         // v7
    uint   instID   : SV_InstanceID; // v8
};

struct VSOut
{
    float4 svPosition : SV_Position;  // o0
    float2 uv0        : TEXCOORD0;    // o1
    float3 normal     : TEXCOORD1;    // o2
    float3 worldPos   : TEXCOORD2;    // o3
    float4 o4_zero    : TEXCOORD4;    // o4.xyzw —— 本变体被清零（[55] mov o4.xyzw, 0）
    float3 o5_sh      : TEXCOORD5;    // o5.xyz —— 本变体装球谐（与 p0.0 的 o4 内容互换）
    float  instID     : TEXCOORD6;    // o6
};

VSOut main(VSIn v)
{
    VSOut o;
    float4 r0 = 0, r1 = 0, r2 = 0;

    // [21] mov r0.y, (0)
    r0.y = 0.0f;
    // [22] mul r0.w, cb0[4].y, cb1[0].y
    r0.w = _TimeScale * _Time.y;
    // [23] iadd r1.x, v8.x, cb4[0].x   —— 整数位模式
    uint idx = v.instID + asuint(f_row0.x);
    // [24] ishl r1.x, r1.x, (3)        —— 每实例 8 行步长
    idx <<= 3;
    r1.x = (float)idx;

    // [25..28] 世界 x/z：O2W 的四行中只取 .x/.z
    r1.y = v.position.y * u_InstRows[idx + 1].x;
    r1.z = v.position.y * u_InstRows[idx + 1].z;
    r1.y = u_InstRows[idx + 0].x * v.position.x + r1.y;
    r1.z = u_InstRows[idx + 0].z * v.position.x + r1.z;
    r1.y = u_InstRows[idx + 2].x * v.position.z + r1.y;
    r1.z = u_InstRows[idx + 2].z * v.position.z + r1.z;
    r1.y = u_InstRows[idx + 3].x * v.position.w + r1.y;
    r1.z = u_InstRows[idx + 3].z * v.position.w + r1.z;

    // [29] mul r2.xy, r1.yzyy, cb0[4].xxxx
    r2.x = r1.y * _WindTiling;
    r2.y = r1.z * _WindTiling;
    // [30] mad r1.yz, r1.yzyy, cb0[4].xxxx, r0.wwww
    r1.y = r1.y * _WindTiling + r0.w;
    r1.z = r1.z * _WindTiling + r0.w;
    // [31] mad r2.xy, r0.wwww, (1.2, 1.2, 0, 0), r2.xyxx
    r2.x = r0.w * 1.2 + r2.x;
    r2.y = r0.w * 1.2 + r2.y;

    // [32] samplel r2.xyzw, r2.xyxx, t0, s0 —— LOD 语义【待验证】，与 p0.0 同处理
    r2 = _Texture0.SampleLevel(_s0, r2.xy, 0.0);
    // [33] mov r0.z, r2.x
    r0.z = r2.x;
    // [34] samplel r2.xyzw, r1.yzyy, t0, s0
    r2 = _Texture0.SampleLevel(_s0, r1.yz, 0.0);
    // [35] mov r0.x, r2.x
    r0.x = r2.x;

    // [36] mul r0.xyz, r0.xyzx, v7.xxxx
    r0.x = r0.x * v.color.x;
    r0.y = r0.y * v.color.x;
    r0.z = r0.z * v.color.x;
    // [37] mad r0.xyz, r0.xyzx, cb0[4].zzzz, v0.xyzx
    r0.x = r0.x * _WindAmount + v.position.x;
    r0.y = r0.y * _WindAmount + v.position.y;
    r0.z = r0.z * _WindAmount + v.position.z;

    // [38] mul r2.xyzw, r0.yyyy, cb5[idx+1]
    r2 = r0.y * u_InstRows[idx + 1];
    // [39] mad r2.xyzw, cb5[idx+0], r0.xxxx, r2.xyzw
    r2 = u_InstRows[idx + 0] * r0.x + r2;
    // [40] mad r0.xyzw, cb5[idx+2], r0.zzzz, r2.xyzw
    r0 = u_InstRows[idx + 2] * r0.z + r2;
    // [41] add r2.xyzw, r0.xyzw, cb5[idx+3]
    r2 = r0 + u_InstRows[idx + 3];
    // [42] mad o3.xyz, cb5[idx+3].xyzx, v0.wwww, r0.xyzx
    o.worldPos.x = u_InstRows[idx + 3].x * v.position.w + r0.x;
    o.worldPos.y = u_InstRows[idx + 3].y * v.position.w + r0.y;
    o.worldPos.z = u_InstRows[idx + 3].z * v.position.w + r0.z;

    // [43..46] 换栈：VP 在 cb3[17..20]
    r0 = r2.y * _unity_MatrixVP1;
    r0 = _unity_MatrixVP0 * r2.x + r0;
    r0 = _unity_MatrixVP2 * r2.z + r0;
    o.svPosition = _unity_MatrixVP3 * r2.w + r0;

    // [47] mad o1.xy, v3.xyxx, cb0[8].xyxx, cb0[8].zwzz
    o.uv0.x = v.uv0.x * _texcoord_ST.x + _texcoord_ST.z;
    o.uv0.y = v.uv0.y * _texcoord_ST.y + _texcoord_ST.w;

    // [48..50] dp3 法线三行（每实例 cb5[idx+4..6]）
    r0.x = dot(v.normal.xyz, u_InstRows[idx + 4].xyz);
    r0.y = dot(v.normal.xyz, u_InstRows[idx + 5].xyz);
    r0.z = dot(v.normal.xyz, u_InstRows[idx + 6].xyz);
    // [51..53] 归一化
    r0.w = dot(r0.xyz, r0.xyz);
    r0.w = 1.0f / sqrt(r0.w);
    r0.x *= r0.w; r0.y *= r0.w; r0.z *= r0.w;
    // [54] mov o2.xyz
    o.normal = r0.xyz;

    // [55..61] 球谐（与 p0.0 完全相同）
    r0.w = r0.y * r0.y;
    r0.w = r0.x * r0.x - r0.w;
    r1 = float4(r0.y * r0.x, r0.z * r0.y, r0.z * r0.z, r0.x * r0.z);
    r0.x = dot(_SH0, r1);
    r0.y = dot(_SH1, r1);
    r0.z = dot(_SH2, r1);
    o.o5_sh.x = _SH3.x * r0.w + r0.x;
    o.o5_sh.y = _SH3.y * r0.w + r0.y;
    o.o5_sh.z = _SH3.z * r0.w + r0.z;

    // [62] mov o5.xyzw, (0,0,0,0)
    o.o4_zero = 0;
    // [63] mov o6.x, v8.x
    o.instID = (float)v.instID;
    return o;
}
