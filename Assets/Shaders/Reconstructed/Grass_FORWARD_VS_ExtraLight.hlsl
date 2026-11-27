// Grass / FORWARD / Vertex —— 逐条对应 Evidence/disasm/Grass/Grass.p0.4.asm（80 条指令）
// p0.4 与 p0.0 的差别只有两块：① 世界坐标中间量留在 r0（[36] dest 从 o3 改成 r0，[49] 再 mov o3）
//   ② [50..77] 多一段"额外 4 盏点光"的累加，并把结果并进 o4。
// 那个额外光源块是**按分量 SIMD 化的 4 盏灯**：cb2[3].xyzw 的第二分量就是第 2 盏灯，
// 所以这里必须整行 float4 一起算，不能拆成循环——拆开就改变了浮点累加顺序。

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

cbuffer UnityPerCamera : register(b1)   // [23] 取 row0.y
{
    float4 _Time;
};

cbuffer UnityLighting : register(b2)    // 46 行
{
    float4 l_row0; float4 l_row1; float4 l_row2;
    float4 _ExtraLightPosX;    // row3  每分量一盏灯
    float4 _ExtraLightPosY;    // row4
    float4 _ExtraLightPosZ;    // row5
    float4 _ExtraLightAttenK;  // row6  [61] d² 的系数
    float4 _ExtraLightCol0;    // row7  第 1 盏灯颜色 rgb 放 .xyz（[67]）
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
    float4 _SH0;  // row42
    float4 _SH1;  // row43
    float4 _SH2;  // row44
    float4 _SH3;  // row45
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
    float4 position : POSITION;   // v0
    float4 normal   : NORMAL;     // v2
    float4 uv0      : TEXCOORD0;  // v3
    float4 color    : COLOR;      // v7
};

struct VSOut
{
    float4 svPosition : SV_Position;  // o0
    float2 uv0        : TEXCOORD0;    // o1
    float3 normal     : TEXCOORD1;    // o2
    float3 worldPos   : TEXCOORD2;    // o3
    float3 shAmbient  : TEXCOORD3;    // o4（p0.4 里 = 额外光源 + 球谐）
    float4 v5         : TEXCOORD5;    // o5
};

VSOut main(VSIn v)
{
    VSOut o;
    float4 r0 = 0;
    float4 r1 = 0;
    float4 r2 = 0;
    float4 r3 = 0;
    float4 r4 = 0;

    // [18..21] 对象 x/z 投影（同 p0.0）
    r0.x = v.position.y * u_ObjectToWorld1.x;
    r0.y = v.position.y * u_ObjectToWorld1.z;
    r0.x = u_ObjectToWorld0.x * v.position.x + r0.x;
    r0.y = u_ObjectToWorld0.z * v.position.x + r0.y;
    r0.x = u_ObjectToWorld2.x * v.position.z + r0.x;
    r0.y = u_ObjectToWorld2.z * v.position.z + r0.y;
    r0.x = u_ObjectToWorld3.x * v.position.w + r0.x;
    r0.y = u_ObjectToWorld3.z * v.position.w + r0.y;

    // [22..25] 风的 UV 相位
    r0.z = r0.x * _WindTiling;
    r0.w = r0.y * _WindTiling;
    r1.x = _TimeScale * _Time.y;
    r0.z = r1.x * 1.2 + r0.z;
    r0.w = r1.x * 1.2 + r0.w;
    r0.x = r0.x * _WindTiling + r1.x;
    r0.y = r0.y * _WindTiling + r1.x;

    // [26][27] 两次采样；LOD 语义【待验证】，两侧同按 0 实现
    r1 = _Texture0.SampleLevel(_s0, r0.xy, 0.0);
    r0 = _Texture0.SampleLevel(_s0, r0.zw, 0.0);
    r1.z = r0.x;
    r1.y = 0.0f;

    // [30][31] 位移量乘顶点色 .x 与 _WindAmount，回到对象空间
    r0.x = r1.x * v.color.x * _WindAmount + v.position.x;
    r0.y = r1.y * v.color.x * _WindAmount + v.position.y;
    r0.z = r1.z * v.color.x * _WindAmount + v.position.z;

    // [32..35] O2W × 位移后位置
    r1 = r0.y * u_ObjectToWorld1;
    r1 = u_ObjectToWorld0 * r0.x + r1;
    r0 = u_ObjectToWorld2 * r0.z + r1;      // dest 仍是 r0，源 r0.z 先读后写
    r1 = r0 + u_ObjectToWorld3;             // 含平移的完整世界坐标

    // [36] mad r0.xyz, cb3[3].xyzx, v0.wwww, r0.xyzx —— 平移项乘**原** v0.w
    r0.x = u_ObjectToWorld3.x * v.position.w + r0.x;
    r0.y = u_ObjectToWorld3.y * v.position.w + r0.y;
    r0.z = u_ObjectToWorld3.z * v.position.w + r0.z;

    // [37..40] VP × 世界坐标（注意用的是 r1，不是 r0）
    r2 = r1.y * _unity_MatrixVP1;
    r2 = _unity_MatrixVP0 * r1.x + r2;
    r2 = _unity_MatrixVP2 * r1.z + r2;
    o.svPosition = _unity_MatrixVP3 * r1.w + r2;

    // [41] UV
    o.uv0.x = v.uv0.x * _texcoord_ST.x + _texcoord_ST.z;
    o.uv0.y = v.uv0.y * _texcoord_ST.y + _texcoord_ST.w;

    // [42..48] 法线归一化（p0.4 里法线落 r1，不是 r0）
    r1.x = dot(v.normal.xyz, u_NormalRow0.xyz);
    r1.y = dot(v.normal.xyz, u_NormalRow1.xyz);
    r1.z = dot(v.normal.xyz, u_NormalRow2.xyz);
    r1.w = dot(r1.xyz, r1.xyz);
    r1.w = 1.0f / sqrt(r1.w);
    r1.x *= r1.w; r1.y *= r1.w; r1.z *= r1.w;
    o.normal = r1.xyz;
    // [49] mov o3.xyz, r0.xyzx —— 世界坐标中间量搬到 o3 才写
    o.worldPos = r0.xyz;

    // ---- [50..69] 额外 4 盏点光（按分量 SIMD） ----
    // [50] add r2 = -r0.x + cb2[3]；[51] r3 = -r0.y + cb2[4]；[52] r0 = -r0.z + cb2[5]
    r2 = _ExtraLightPosX - r0.x;            // d.x
    r3 = _ExtraLightPosY - r0.y;            // d.y
    r0 = _ExtraLightPosZ - r0.z;            // d.z（覆盖 r0，此后 r0 是 d.z）
    // [53..57] dot(d, n) 逐分量累加；[54][55][58] 同时算 d²
    r4 = r3 * r1.y;
    r3 = r3 * r3;
    r3 = r2 * r2 + r3;
    r2 = r2 * r1.x + r4;
    r2 = r0 * r1.z + r2;                    // r2 = dot(d, n)（每分量一盏灯）
    r0 = r0 * r0 + r3;                      // r0 = d²
    // [59] max(d², 1e-6) —— 立即数 1e-06
    r0 = max(r0, float4(1e-06f, 1e-06f, 1e-06f, 1e-06f));
    // [60] rsq r3.xyzw, r0.xyzw —— **标量指令**：只取 r0.x 的倒数平方根再广播到四个分量
    //     （D3D10 规范里 rsq 属 scalar op）。写成逐分量 sqrt 会让另外 3 盏灯的衰减走自己的 d²，
    //     与 PC 原版不符；原版这里对 4 盏灯共用一个 |d|，属原 shader 行为，必须照抄。
    float invLen = 1.0f / sqrt(r0.x);
    r3 = float4(invLen, invLen, invLen, invLen);
    // [61] mad r0 = d² * cb2[6] + 1
    r0 = r0 * _ExtraLightAttenK + float4(1, 1, 1, 1);
    // [62] div r0 = 1 / (1 + k·d²)  ← 1/(1+kd²) 衰减
    r0 = 1.0f / r0;
    // [63] mul r2 = dot(d,n) * (1/|d|)   [64] max(r2, 0)   [65] r0 = 衰减 * 余弦
    r2 = r2 * r3;
    r2 = max(r2, float4(0, 0, 0, 0));
    r0 = r0 * r2;
    // [66..69] 4 盏灯颜色按 r0 的四个分量加权求和
    r2.xyz = _ExtraLightCol1.xyz * r0.y;
    r2.xyz = _ExtraLightCol0.xyz * r0.x + r2.xyz;
    r0.xyz = _ExtraLightCol2.xyz * r0.z + r2.xyz;
    r0.xyz = _ExtraLightCol3.xyz * r0.w + r0.xyz;   // r0.xyz = 额外光源总和

    // [70..72] 球谐二次项（[70][71] 用 r1 = 法线）
    r0.w = r1.y * r1.y;
    r0.w = r1.x * r1.x - r0.w;
    r1 = float4(r1.y * r1.x, r1.z * r1.y, r1.z * r1.z, r1.x * r1.z);
    // [73..76]
    r2.x = dot(_SH0, r1);
    r2.y = dot(_SH1, r1);
    r2.z = dot(_SH2, r1);
    r1.xyz = _SH3.xyz * r0.w + r2.xyz;
    // [77] add o4 = 额外光源 + 球谐
    o.shAmbient = r0.xyz + r1.xyz;

    // [78]
    o.v5 = 0;
    return o;
}
