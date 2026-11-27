// Grass / FORWARD / Vertex / INSTANCED + FOG —— 逐条对应 Evidence/disasm/Grass/Grass.p0.10.asm（69 条）
//
// p0.10 = p0.8（每实例 cb5 矩阵栈） + p0.2（屏幕雾块）：
//   [43..47] 裁剪坐标留在 r0（[47] mov o0），雾块 [63..66] 读的 r0 是完整裁剪坐标；
//   [49..55] 法线先落 r2、归一化进 r1，球谐也跟着用 r1。
//   实例索引仍是 r1.x = (v8 + cb4[0].x) << 3，雾块只写 r0.y，不影响索引。
//
// 【待验证】cb4[0].x 与实例 ID 走整数位模式（iadd/ishl 对浮点寄存器做整数运算）。
//   这里按 asuint 位模式实现；若运行时该字段是"浮点值语义"，[23]/[24] 结果就会不同，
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

cbuffer UnityPerCamera : register(b1)   // dcl cb1[6]：雾块用 row5.x
{
    float4 _Time;         // row0
    float4 c_row1; float4 c_row2; float4 c_row3; float4 c_row4;
    float4 _FogParams;    // row5，只取 .x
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
    float3 shAmbient  : TEXCOORD3;    // o4
    float4 v5         : TEXCOORD5;    // o5（雾块占用）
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
    // [23] iadd r1.x, v8.x, cb4[0].x —— 整数位模式
    uint idx = v.instID + asuint(f_row0.x);
    // [24] ishl r1.x, r1.x, (3) —— 每实例 8 行步长
    idx <<= 3;
    r1.x = (float)idx;

    // [25..28] 世界 x/z：只取每实例 O2W 四行的 .x/.z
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
    // [31] mad r2.xy, r0.wwww, (1.2,1.2,0,0), r2.xyxx
    r2.x = r0.w * 1.2 + r2.x;
    r2.y = r0.w * 1.2 + r2.y;

    // [32] samplel r2, r2.xyxx, t0 —— LOD 语义【待验证】
    r2 = _Texture0.SampleLevel(_s0, r2.xy, 0.0);
    // [33] mov r0.z, r2.x
    r0.z = r2.x;
    // [34] samplel r2, r1.yzyy, t0
    r2 = _Texture0.SampleLevel(_s0, r1.yz, 0.0);
    // [35] mov r0.x, r2.x
    r0.x = r2.x;

    // [36][37] 位移量乘顶点色 .x 与 _WindAmount
    r0.x = r0.x * v.color.x * _WindAmount + v.position.x;
    r0.y = r0.y * v.color.x * _WindAmount + v.position.y;
    r0.z = r0.z * v.color.x * _WindAmount + v.position.z;

    // [38..41] 每实例 O2W × 位移后位置
    r2 = r0.y * u_InstRows[idx + 1];
    r2 = u_InstRows[idx + 0] * r0.x + r2;
    r0 = u_InstRows[idx + 2] * r0.z + r2;
    r2 = r0 + u_InstRows[idx + 3];
    // [42] o3 用平移行 .xyz 乘原 v0.w
    o.worldPos.x = u_InstRows[idx + 3].x * v.position.w + r0.x;
    o.worldPos.y = u_InstRows[idx + 3].y * v.position.w + r0.y;
    o.worldPos.z = u_InstRows[idx + 3].z * v.position.w + r0.z;

    // [43..46] VP 在 cb3[17..20]；裁剪坐标留在 r0
    r0 = r2.y * _unity_MatrixVP1;
    r0 = _unity_MatrixVP0 * r2.x + r0;
    r0 = _unity_MatrixVP2 * r2.z + r0;
    r0 = _unity_MatrixVP3 * r2.w + r0;
    // [47] mov o0
    o.svPosition = r0;

    // [48] UV
    o.uv0.x = v.uv0.x * _texcoord_ST.x + _texcoord_ST.z;
    o.uv0.y = v.uv0.y * _texcoord_ST.y + _texcoord_ST.w;

    // [49..51] 法线三行先落 r2
    r2.x = dot(v.normal.xyz, u_InstRows[idx + 4].xyz);
    r2.y = dot(v.normal.xyz, u_InstRows[idx + 5].xyz);
    r2.z = dot(v.normal.xyz, u_InstRows[idx + 6].xyz);
    // [52][53] 归一化标量
    r1.x = dot(r2.xyz, r2.xyz);
    r1.x = 1.0f / sqrt(r1.x);
    // [54] mul r1.xyz, r1.xxxx, r2.xyzx —— r1.x 自身也被覆盖，源是旧 r1.x
    float invN = r1.x;
    r1 = float4(r2.x * invN, r2.y * invN, r2.z * invN, r1.w);
    // [55] mov o2
    o.normal = r1.xyz;

    // [56..62] 球谐（用 r1 = 法线）
    r1.w = r1.y * r1.y;
    r1.w = r1.x * r1.x - r1.w;
    r2 = float4(r1.y * r1.x, r1.z * r1.y, r1.z * r1.z, r1.x * r1.z);
    r1.x = dot(_SH0, r2);
    r1.y = dot(_SH1, r2);
    r1.z = dot(_SH2, r2);
    o.shAmbient.x = _SH3.x * r1.w + r1.x;
    o.shAmbient.y = _SH3.y * r1.w + r1.y;
    o.shAmbient.z = _SH3.z * r1.w + r1.z;

    // ---- [63..66] 屏幕雾，源是 r0 = 完整裁剪坐标 ----
    // [63] mul r0.y, r0.y, cb1[5].x
    r0.y = r0.y * _FogParams.x;
    // [64] mul r1.xzw, r0.xxwy, (0.5,0,0.5,0.5) —— 写掩码 .xzw 按位置取源分量：
    //      dest.x ← src[0]=r0.x，dest.z ← src[2]=r0.w，dest.w ← src[3]=r0.y
    // [65] mov o5.zw, r0.zzzw
    o.v5.z = r0.z;
    o.v5.w = r0.w;
    // [66] add o5.xy, r1.zzzz, r1.xwxx
    // 注意 swizzle 映射：r0.xxwy 的第三个分量是 r0.w、第四个是 r0.y
    o.v5.x = r0.w * 0.5f + r0.x * 0.5f;
    o.v5.y = r0.w * 0.5f + r0.y * 0.5f;

    // [67] mov o6.x, v8.x
    o.instID = (float)v.instID;
    return o;
}
