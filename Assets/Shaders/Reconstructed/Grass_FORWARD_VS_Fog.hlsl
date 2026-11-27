// Grass / FORWARD / Vertex / FOG —— 逐条对应 Evidence/disasm/Grass/Grass.p0.2.asm
// 与 p0.0 的差别：[57..60] 用裁剪坐标与 cb1[5].x 算屏幕雾坐标写进 o5，cb1 声明 6 行（p0.0 只 1 行）。
// 所有数值、寄存器、cbuffer 行号均来自 DXBC SM4.0 指令流，不含任何"看起来像"的补写。
// 行号注释里的 [n] = 反汇编清单里的指令序号（asm 文本首列序号与 dxbcvm 列表下标差 1，以 asm 序号为准）。

// 两套矩阵栈必须分清（早期版本在这里抄反过，已由 _tools/vs_diff_grass.py 1000 例比对纠正）：
//   cb3[0..3]  = 对象->世界（O2W），[32..36] 用它算世界坐标仍与裁剪坐标的中间量
//   cb3[4..6]  = 法线三行（只做 dot3，不含平移）
//   cb4[17..20] = 视图投影（VP），[37..40] 用它把世界坐标变裁剪坐标

// ---- 常量缓冲（布局来自 Shader.json cbuffers 的 offset/size，行号已换算成 float4 行） ----
cbuffer Globals : register(b0)          // 144 B = 9 行
{
    float4 g_row0; float4 g_row1; float4 g_row2; float4 g_row3;
    float  _WindTiling;   // row4.x  @64
    float  _TimeScale;    // row4.y  @68
    float  _WindAmount;   // row4.z  @72
    float  g_row4w;
    float4 g_row5; float4 g_row6; float4 g_row7;
    float4 _texcoord_ST;  // row8    @128
};

cbuffer UnityPerCamera : register(b1)   // 6 行；[23] 取 row0.y，[57] 取 row5.x（雾密度）
{
    float4 _Time;   // (t/20, t, t*2, t*3)
    float4 c_row1; float4 c_row2; float4 c_row3; float4 c_row4;
    float4 c_row5;  // [57] 只取 .x
};

cbuffer UnityLighting : register(b2)    // 46 行；[42..45] 球谐四行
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
    float4 _SH0;  // row42
    float4 _SH1;  // row43
    float4 _SH2;  // row44
    float4 _SH3;  // row45
};

cbuffer UnityPerDraw : register(b3)     // dcl_constantbuffer cb3[7]
{
    float4 u_ObjectToWorld0; float4 u_ObjectToWorld1; float4 u_ObjectToWorld2; float4 u_ObjectToWorld3;
    float4 u_NormalRow0;     float4 u_NormalRow1;     float4 u_NormalRow2;
};

cbuffer UnityPerFrame : register(b4)    // dcl_constantbuffer cb4[21]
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
    float4 position : POSITION;   // v0
    float4 normal   : NORMAL;     // v2（dcl v2.xyz）
    float4 uv0      : TEXCOORD0;  // v3（dcl v3.xy）
    float4 color    : COLOR;      // v7（dcl v7.x）
};

struct VSOut
{
    float4 svPosition : SV_Position;  // o0
    float2 uv0        : TEXCOORD0;    // o1
    float3 normal     : TEXCOORD1;    // o2
    float3 worldPos   : TEXCOORD2;    // o3
    float3 shAmbient  : TEXCOORD3;    // o4
    float4 v5         : TEXCOORD5;    // o5
};

VSOut main(VSIn v)
{
    VSOut o;
    float4 r0 = 0, r1 = 0;

    // [18] mul r0.xy, v0.yyyy, cb3[1].xzxx —— 只取 O2W 的 .x/.z，做对象->世界的 x/z 投影
    r0.x = v.position.y * u_ObjectToWorld1.x;
    r0.y = v.position.y * u_ObjectToWorld1.z;
    // [19] mad r0.xy, cb3[0].xzxx, v0.xxxx, r0.xyxx
    r0.x = u_ObjectToWorld0.x * v.position.x + r0.x;
    r0.y = u_ObjectToWorld0.z * v.position.x + r0.y;
    // [20] mad r0.xy, cb3[2].xzxx, v0.zzzz, r0.xyxx
    r0.x = u_ObjectToWorld2.x * v.position.z + r0.x;
    r0.y = u_ObjectToWorld2.z * v.position.z + r0.y;
    // [21] mad r0.xy, cb3[3].xzxx, v0.wwww, r0.xyxx
    r0.x = u_ObjectToWorld3.x * v.position.w + r0.x;
    r0.y = u_ObjectToWorld3.z * v.position.w + r0.y;

    // [22] mul r0.zw, r0.xxxy, cb0[4].xxxx
    r0.z = r0.x * _WindTiling;
    r0.w = r0.y * _WindTiling;
    // [23] mul r1.x, cb0[4].y, cb1[0].y
    r1.x = _TimeScale * _Time.y;
    // [24] mad r0.zw, r1.xxxx, (0,0,1.2,1.2), r0.zzzw —— 相位里的 1.2 是硬编码立即数
    r0.z = r1.x * 1.2 + r0.z;
    r0.w = r1.x * 1.2 + r0.w;
    // [25] mad r0.xy, r0.xyxx, cb0[4].xxxx, r1.xxxx
    r0.x = r0.x * _WindTiling + r1.x;
    r0.y = r0.y * _WindTiling + r1.x;

    // [26] samplel r1.xyzw, r0.xyxx, t0, s0 ; extra=16385,0
    //      LOD 语义【待验证】：extra dword 是否携带 LOD、地址 .z 是否被当作 LOD，
    //      两条都未证实，故此处按 0 实现；与 PC 做像素比对前不得视为 1:1。
    r1 = _Texture0.SampleLevel(_s0, r0.xy, 0.0);
    // [27] samplel r0.xyzw, r0.zwzz, t0, s0（同一张贴图的第二次采样，覆盖 r0）
    r0 = _Texture0.SampleLevel(_s0, r0.zw, 0.0);
    // [28] mov r1.z, r0.x
    r1.z = r0.x;
    // [29] mov r1.y, (0)
    r1.y = 0.0f;
    // [30] mul r0.xyz, r1.xyzx, v7.xxxx —— 顶点色只乘 .x
    r0.x = r1.x * v.color.x;
    r0.y = r1.y * v.color.x;
    r0.z = r1.z * v.color.x;
    // [31] mad r0.xyz, r0.xyzx, cb0[4].zzzz, v0.xyzx —— 位移后回到对象空间
    r0.x = r0.x * _WindAmount + v.position.x;
    r0.y = r0.y * _WindAmount + v.position.y;
    r0.z = r0.z * _WindAmount + v.position.z;

    // [32] mul r1.xyzw, r0.yyyy, cb3[1].xyzw —— 开始 O2W * 位移后位置
    r1 = r0.y * u_ObjectToWorld1;
    // [33] mad r1.xyzw, cb3[0].xyzw, r0.xxxx, r1.xyzw
    r1 = u_ObjectToWorld0 * r0.x + r1;
    // [34] mad r0.xyzw, cb3[2].xyzw, r0.zzzz, r1.xyzw —— 注意 dest 是 r0，源 r0.z 先读后写
    r0 = u_ObjectToWorld2 * r0.z + r1;
    // [35] add r1.xyzw, r0.xyzw, cb3[3].xyzw —— 含平移的完整世界坐标
    r1 = r0 + u_ObjectToWorld3;
    // [36] mad o3.xyz, cb3[3].xyzx, v0.wwww, r0.xyzx —— 平移项乘的是**原** v0.w
    o.worldPos.x = u_ObjectToWorld3.x * v.position.w + r0.x;
    o.worldPos.y = u_ObjectToWorld3.y * v.position.w + r0.y;
    o.worldPos.z = u_ObjectToWorld3.z * v.position.w + r0.z;

    // [37] mul r0.xyzw, r1.yyyy, cb4[18].xyzw —— 换栈：VP 行乘 r1
    r0 = r1.y * _unity_MatrixVP1;
    // [38] mad r0.xyzw, cb4[17].xyzw, r1.xxxx, r0.xyzw
    r0 = _unity_MatrixVP0 * r1.x + r0;
    // [39] mad r0.xyzw, cb4[19].xyzw, r1.zzzz, r0.xyzw
    r0 = _unity_MatrixVP2 * r1.z + r0;
    // [40] mad r0.xyzw, cb4[20].xyzw, r1.wwww, r0.xyzw   ← 本变体 dest 是 r0（不是 o0）
    r0 = _unity_MatrixVP3 * r1.w + r0;
    // [41] mov o0.xyzw, r0.xyzw
    o.svPosition = r0;

    // [41] mad o1.xy, v3.xyxx, cb0[8].xyxx, cb0[8].zwzz
    o.uv0.x = v.uv0.x * _texcoord_ST.x + _texcoord_ST.z;
    o.uv0.y = v.uv0.y * _texcoord_ST.y + _texcoord_ST.w;

    // [42..44] dp3 r0.xyz, v2.xyzx, cb3[4..6].xyzx
    r0.x = dot(v.normal.xyz, u_NormalRow0.xyz);
    r0.y = dot(v.normal.xyz, u_NormalRow1.xyz);
    r0.z = dot(v.normal.xyz, u_NormalRow2.xyz);
    // [45] dp3 r0.w, r0.xyzx, r0.xyzx
    r0.w = dot(r0.xyz, r0.xyz);
    // [46] rsq r0.w, r0.w
    r0.w = 1.0f / sqrt(r0.w);
    // [47] mul r0.xyz, r0.wwww, r0.xyzx
    r0.x *= r0.w; r0.y *= r0.w; r0.z *= r0.w;
    // [48] mov o2.xyz, r0.xyzx
    o.normal = r0.xyz;

    // [49] mul r0.w, r0.y, r0.y
    r0.w = r0.y * r0.y;
    // [50] mad r0.w, r0.x, r0.x, -r0.w —— 二次项 x²−y²
    r0.w = r0.x * r0.x - r0.w;
    // [51] mul r1.xyzw, r0.yzzx, r0.xyzz —— 逐分量：y*x, z*y, z*z, x*z
    r1 = float4(r0.y * r0.x, r0.z * r0.y, r0.z * r0.z, r0.x * r0.z);
    // [52..54] dp4 r0.xyz, cb2[42..44].xyzw, r1.xyzw
    r0.x = dot(_SH0, r1);
    r0.y = dot(_SH1, r1);
    r0.z = dot(_SH2, r1);
    // [55] mad o4.xyz, cb2[45].xyzx, r0.wwww, r0.xyzx
    o.shAmbient.x = _SH3.x * r0.w + r0.x;
    o.shAmbient.y = _SH3.y * r0.w + r0.y;
    o.shAmbient.z = _SH3.z * r0.w + r0.z;

    // [57] mul r0.y, r0.y, cb1[5].x —— 注意此刻 r0 = 裁剪坐标（[37..40] 的结果）
    r0.y = r0.y * c_row5.x;
    // [58] mul r1.xzw, r0.xxwy, (0.5, 0, 0.5, 0.5)
    r1.x = r0.x * 0.5;
    r1.z = r0.w * 0.5;
    r1.w = r0.y * 0.5;
    // [59] mov o5.zw, r0.zzzw
    o.v5.z = r0.z;
    o.v5.w = r0.w;
    // [60] add o5.xy, r1.zzzz, r1.xwxx
    o.v5.x = r1.z + r1.x;
    o.v5.y = r1.z + r1.w;
    return o;
}
