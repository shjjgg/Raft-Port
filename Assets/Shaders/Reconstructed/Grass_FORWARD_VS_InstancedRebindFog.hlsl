// Grass / FORWARD / Vertex / INSTANCED（cbuffer 重绑版）+ FOG —— 逐条对应 Evidence/disasm/Grass/Grass.p0.11.asm（70 条）
// 比 p0.9 多：cb1 声明 6 行、裁剪坐标留 r0（[48] mov o0）、[64..67] 雾块。
// 注意本变体法线落在 r1.yzw（y=n.x, z=n.y, w=n.z），球谐用的 swizzle 与 p0.9 不同但结果等价。
//
// 与 p0.8 同属"每实例矩阵栈"，但**常量缓冲的绑定整体挪了位**，三个数组换了位置：
//   p0.8:  O2W+法线在 cb5（步长 8 行，索引 = (id+base)<<3）、VP 在 cb3[17..20]、实例基址在 cb4[0].x
//   p0.9:  O2W+法线在 cb4（同样的 <<3 索引）、VP 在 cb2[17..20]、实例基址在 cb3[0].x
//   球谐在 p0.9 变成**每实例数组** cb5[r1.x + 3..6]（p0.8 是全局 cb2[42..45]）。
//
// 关键细节（照指令，不做"更合理"的改写）：
//   [23] iadd r1.x, v8.x, cb3[0].x  → r1.x 保持**未移位**的实例号
//   [24] ishl r1.y, r1.x, (3)      → 只有 r1.y 是移位后的行索引，cb4 用它
//   [59..62] 球谐用 r1.x（未移位）：row = round(r1.x) + 3..6，两实例会重叠（原 shader 行为）
//   [25] imul null, r1.x, r1.x     → 目的寄存器被丢弃的死代码，对结果无影响
//
// 【待验证】cb3[0].x 与实例 ID 走整数位模式（iadd/ishl 对浮点寄存器做整数运算）。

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

cbuffer UnityLighting : register(b2)    // 21 行；[17..20] 是 VP（p0.8 里 VP 在 cb3）
{
    float4 l_row0; float4 l_row1; float4 l_row2; float4 l_row3;
    float4 l_row4; float4 l_row5; float4 l_row6; float4 l_row7;
    float4 l_row8; float4 l_row9; float4 l_row10; float4 l_row11;
    float4 l_row12; float4 l_row13; float4 l_row14; float4 l_row15;
    float4 l_row16;
    float4 _unity_MatrixVP0;  // 17
    float4 _unity_MatrixVP1;  // 18
    float4 _unity_MatrixVP2;  // 19
    float4 _unity_MatrixVP3;  // 20
};

cbuffer UnityPerDraw : register(b3)     // 1 行：只用到 .x，实例索引基址
{
    float4 d_row0;
};

cbuffer UnityPerDrawInstanced : register(b4)   // 15 行：每实例 8 行步长，占用 0..6
{
    float4 u_InstRows[15];
};

cbuffer UnityPerInstanceLighting : register(b5) // 14 行：每实例球谐（步长 1 行，见文件头）
{
    float4 u_InstSH[14];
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
    float4 r0 = 0, r1 = 0, r2 = 0;

    // [21] mov r0.y, (0)
    r0.y = 0.0f;
    // [22] mul r0.w, cb0[4].y, cb1[0].y
    r0.w = _TimeScale * _Time.y;
    // [23] iadd r1.x, v8.x, cb3[0].x —— 未移位的实例号
    uint rawIdx = v.instID + asuint(d_row0.x);
    // [24] ishl r1.y, r1.x, (3) —— 只有 y 是移位后的行索引
    uint rowIdx = rawIdx << 3;
    r1.x = (float)rawIdx;
    r1.y = (float)rowIdx;
    // [25] imul null, r1.x, r1.x —— 死代码（目的为 null），原样保留注释不实现

    // [26..29] 世界 x/z：只取每实例 O2W 四行的 .x/.z
    r1.z = v.position.y * u_InstRows[rowIdx + 1].x;
    r1.w = v.position.y * u_InstRows[rowIdx + 1].z;
    r1.z = u_InstRows[rowIdx + 0].x * v.position.x + r1.z;
    r1.w = u_InstRows[rowIdx + 0].z * v.position.x + r1.w;
    r1.z = u_InstRows[rowIdx + 2].x * v.position.z + r1.z;
    r1.w = u_InstRows[rowIdx + 2].z * v.position.z + r1.w;
    r1.z = u_InstRows[rowIdx + 3].x * v.position.w + r1.z;
    r1.w = u_InstRows[rowIdx + 3].z * v.position.w + r1.w;

    // [30] mul r2.xy, r1.zwzz, cb0[4].xxxx
    r2.x = r1.z * _WindTiling;
    r2.y = r1.w * _WindTiling;
    // [31] mad r1.zw, r1.zwzz, cb0[4].xxxx, r0.wwww
    r1.z = r1.z * _WindTiling + r0.w;
    r1.w = r1.w * _WindTiling + r0.w;
    // [32] mad r2.xy, r0.wwww, (1.2,1.2,0,0), r2.xyxx
    r2.x = r0.w * 1.2 + r2.x;
    r2.y = r0.w * 1.2 + r2.y;

    // [33] samplel r2, r2.xyxx —— LOD 语义【待验证】
    r2 = _Texture0.SampleLevel(_s0, r2.xy, 0.0);
    // [34] mov r0.z, r2.x
    r0.z = r2.x;
    // [35] samplel r2, r1.zwzz
    r2 = _Texture0.SampleLevel(_s0, r1.zw, 0.0);
    // [36] mov r0.x, r2.x
    r0.x = r2.x;

    // [37][38] 位移量乘顶点色 .x 与 _WindAmount，回到对象空间
    r0.x = r0.x * v.color.x * _WindAmount + v.position.x;
    r0.y = r0.y * v.color.x * _WindAmount + v.position.y;
    r0.z = r0.z * v.color.x * _WindAmount + v.position.z;

    // [39..42] 每实例 O2W × 位移后位置
    r2 = r0.y * u_InstRows[rowIdx + 1];
    r2 = u_InstRows[rowIdx + 0] * r0.x + r2;
    r0 = u_InstRows[rowIdx + 2] * r0.z + r2;
    r2 = r0 + u_InstRows[rowIdx + 3];
    // [43] o3 用平移行 .xyz 乘原 v0.w
    o.worldPos.x = u_InstRows[rowIdx + 3].x * v.position.w + r0.x;
    o.worldPos.y = u_InstRows[rowIdx + 3].y * v.position.w + r0.y;
    o.worldPos.z = u_InstRows[rowIdx + 3].z * v.position.w + r0.z;

    // [44..47] VP 在 cb2[17..20]（本变体这里是 cb2，不是 cb3）
    r0 = r2.y * _unity_MatrixVP1;
    r0 = _unity_MatrixVP0 * r2.x + r0;
    r0 = _unity_MatrixVP2 * r2.z + r0;
    r0 = _unity_MatrixVP3 * r2.w + r0;   // [47] dest 是 r0，雾块要用整四分量
    o.svPosition = r0;

    // [48] UV
    o.uv0.x = v.uv0.x * _texcoord_ST.x + _texcoord_ST.z;
    o.uv0.y = v.uv0.y * _texcoord_ST.y + _texcoord_ST.w;

    // [49..54] 法线三行（每实例 cb4[rowIdx+4..6]）归一化
    r0.x = dot(v.normal.xyz, u_InstRows[rowIdx + 4].xyz);
    r0.y = dot(v.normal.xyz, u_InstRows[rowIdx + 5].xyz);
    r0.z = dot(v.normal.xyz, u_InstRows[rowIdx + 6].xyz);
    r0.w = dot(r0.xyz, r0.xyz);
    r0.w = 1.0f / sqrt(r0.w);
    r0.x *= r0.w; r0.y *= r0.w; r0.z *= r0.w;
    // [55] mov o2
    o.normal = r0.xyz;

    // [56..58] 球谐二次项
    r0.w = r0.y * r0.y;
    r0.w = r0.x * r0.x - r0.w;
    r2 = float4(r0.y * r0.x, r0.z * r0.y, r0.z * r0.z, r0.x * r0.z);
    // [59..62] 球谐行来自每实例 cb5，索引是**未移位**的 rawIdx
    o.shAmbient.x = u_InstSH[rawIdx + 6].x * r0.w + dot(u_InstSH[rawIdx + 3], r2);
    o.shAmbient.y = u_InstSH[rawIdx + 6].y * r0.w + dot(u_InstSH[rawIdx + 4], r2);
    o.shAmbient.z = u_InstSH[rawIdx + 6].z * r0.w + dot(u_InstSH[rawIdx + 5], r2);

    // ---- [64..67] 屏幕雾，源是 r0 = 完整裁剪坐标 ----
    // [65] mul r1.xzw, r0.xxwy, (0.5,0,0.5,0.5) —— dest.z ← 源第 3 分量 = r0.w
    float fogY = r0.y * _FogParams.x;
    o.v5.z = r0.z;
    o.v5.w = r0.w;
    o.v5.x = r0.w * 0.5f + r0.x * 0.5f;
    o.v5.y = r0.w * 0.5f + fogY * 0.5f;
    o.instID = (float)v.instID;
    return o;
}
