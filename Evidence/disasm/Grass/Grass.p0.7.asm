# Grass.p0.7.dxbc  program_type=1 sm4.0 dwords=621
   0  dclconstantbuffer cb0[9].xyzw
   1  dclconstantbuffer cb1[6].xyzw
   2  dclconstantbuffer cb2[46].xyzw
   3  dclconstantbuffer cb3[7].xyzw
   4  dclconstantbuffer cb4[21].xyzw
   5  dclsampler s0
   6  dclresource t0  ; extra=21845
   7  dclinput v0.xyzw
   8  dclinput v2.xyz
   9  dclinput v3.xy
  10  dclinput v7.x
  11  dcloutputsiv o0.xyzw  ; extra=1
  12  dcloutput o1.xy
  13  dcloutput o2.xyz
  14  dcloutput o3.xyz
  15  dcloutput o4.xyz
  16  dcloutput o5.xyzw
  17  dcltemps   ; extra=6
  18  mul r0.xy, v0.yyyy, cb3[1].xzxx
  19  mad r0.xy, cb3[0].xzxx, v0.xxxx, r0.xyxx
  20  mad r0.xy, cb3[2].xzxx, v0.zzzz, r0.xyxx
  21  mad r0.xy, cb3[3].xzxx, v0.wwww, r0.xyxx
  22  mul r0.zw, r0.xxxy, cb0[4].xxxx
  23  mul r1.x, cb0[4].y, cb1[0].y
  24  mad r0.zw, r1.xxxx, (0, 0, 1.2, 1.2), r0.zzzw
  25  mad r0.xy, r0.xyxx, cb0[4].xxxx, r1.xxxx
  26  samplel r1.xyzw, r0.xyxx, t0.xyzw, s0  ; extra=16385,0
  27  samplel r0.xyzw, r0.zwzz, t0.xyzw, s0  ; extra=16385,0
  28  mov r1.z, r0.x
  29  mov r1.y, (0)
  30  mul r0.xyz, r1.xyzx, v7.xxxx
  31  mad r0.xyz, r0.xyzx, cb0[4].zzzz, v0.xyzx
  32  mul r1.xyzw, r0.yyyy, cb3[1].xyzw
  33  mad r1.xyzw, cb3[0].xyzw, r0.xxxx, r1.xyzw
  34  mad r0.xyzw, cb3[2].xyzw, r0.zzzz, r1.xyzw
  35  add r1.xyzw, r0.xyzw, cb3[3].xyzw
  36  mad r0.xyz, cb3[3].xyzx, v0.wwww, r0.xyzx
  37  mul r2.xyzw, r1.yyyy, cb4[18].xyzw
  38  mad r2.xyzw, cb4[17].xyzw, r1.xxxx, r2.xyzw
  39  mad r2.xyzw, cb4[19].xyzw, r1.zzzz, r2.xyzw
  40  mad r1.xyzw, cb4[20].xyzw, r1.wwww, r2.xyzw
  41  mov o0.xyzw, r1.xyzw
  42  mad o1.xy, v3.xyxx, cb0[8].xyxx, cb0[8].zwzz
  43  dp3 r2.x, v2.xyzx, cb3[4].xyzx
  44  dp3 r2.y, v2.xyzx, cb3[5].xyzx
  45  dp3 r2.z, v2.xyzx, cb3[6].xyzx
  46  dp3 r0.w, r2.xyzx, r2.xyzx
  47  rsq r0.w, r0.w
  48  mul r2.xyz, r0.wwww, r2.xyzx
  49  mov o2.xyz, r2.xyzx
  50  mov o3.xyz, r0.xyzx
  51  add r3.xyzw, -r0.xxxx, cb2[3].xyzw
  52  add r4.xyzw, -r0.yyyy, cb2[4].xyzw
  53  add r0.xyzw, -r0.zzzz, cb2[5].xyzw
  54  mul r5.xyzw, r2.yyyy, r4.xyzw
  55  mul r4.xyzw, r4.xyzw, r4.xyzw
  56  mad r4.xyzw, r3.xyzw, r3.xyzw, r4.xyzw
  57  mad r3.xyzw, r3.xyzw, r2.xxxx, r5.xyzw
  58  mad r3.xyzw, r0.xyzw, r2.zzzz, r3.xyzw
  59  mad r0.xyzw, r0.xyzw, r0.xyzw, r4.xyzw
  60  max r0.xyzw, r0.xyzw, (1e-06, 1e-06, 1e-06, 1e-06)
  61  rsq r4.xyzw, r0.xyzw
  62  mad r0.xyzw, r0.xyzw, cb2[6].xyzw, (1, 1, 1, 1)
  63  div r0.xyzw, (1, 1, 1, 1), r0.xyzw
  64  mul r3.xyzw, r3.xyzw, r4.xyzw
  65  max r3.xyzw, r3.xyzw, (0, 0, 0, 0)
  66  mul r0.xyzw, r0.xyzw, r3.xyzw
  67  mul r3.xyz, r0.yyyy, cb2[8].xyzx
  68  mad r3.xyz, cb2[7].xyzx, r0.xxxx, r3.xyzx
  69  mad r0.xyz, cb2[9].xyzx, r0.zzzz, r3.xyzx
  70  mad r0.xyz, cb2[10].xyzx, r0.wwww, r0.xyzx
  71  mul r0.w, r2.y, r2.y
  72  mad r0.w, r2.x, r2.x, -r0.w
  73  mul r2.xyzw, r2.yzzx, r2.xyzz
  74  dp4 r3.x, cb2[42].xyzw, r2.xyzw
  75  dp4 r3.y, cb2[43].xyzw, r2.xyzw
  76  dp4 r3.z, cb2[44].xyzw, r2.xyzw
  77  mad r2.xyz, cb2[45].xyzx, r0.wwww, r3.xyzx
  78  add o4.xyz, r0.xyzx, r2.xyzx
  79  mul r0.x, r1.y, cb1[5].x
  80  mul r0.w, r0.x, (0.5)
  81  mul r0.xz, r1.xxwx, (0.5, 0, 0.5, 0)
  82  mov o5.zw, r1.zzzw
  83  add o5.xy, r0.zzzz, r0.xwxx
  84  ret
# instructions=85 raw_fallback=0 declared_len=621
