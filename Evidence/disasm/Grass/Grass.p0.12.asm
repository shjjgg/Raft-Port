# Grass.p0.12.dxbc  program_type=1 sm4.0 dwords=645
   0  dclconstantbuffer cb0[9].xyzw
   1  dclconstantbuffer cb1[1].xyzw
   2  dclconstantbuffer cb2[46].xyzw
   3  dclconstantbuffer cb3[21].xyzw
   4  dclconstantbuffer cb4[1].xyzw
   5  dclconstantbuffer cb5[15].xyzw
   6  dclsampler s0
   7  dclresource t0  ; extra=21845
   8  dclinput v0.xyzw
   9  dclinput v2.xyz
  10  dclinput v3.xy
  11  dclinput v7.x
  12  dclinputsgv v8.x  ; extra=8
  13  dcloutputsiv o0.xyzw  ; extra=1
  14  dcloutput o1.xy
  15  dcloutput o2.xyz
  16  dcloutput o3.xyz
  17  dcloutput o4.xyz
  18  dcloutput o5.xyzw
  19  dcloutput o6.x
  20  dcltemps   ; extra=5
  21  mov r0.y, (0)
  22  mul r0.w, cb0[4].y, cb1[0].y
  23  iadd r1.x, v8.x, cb4[0].x
  24  ishl r1.x, r1.x, (3)
  25  mul r1.yz, v0.yyyy, cb5[r1.x+1].xxzx
  26  mad r1.yz, cb5[r1.x].xxzx, v0.xxxx, r1.yyzy
  27  mad r1.yz, cb5[r1.x+2].xxzx, v0.zzzz, r1.yyzy
  28  mad r1.yz, cb5[r1.x+3].xxzx, v0.wwww, r1.yyzy
  29  mul r2.xy, r1.yzyy, cb0[4].xxxx
  30  mad r1.yz, r1.yyzy, cb0[4].xxxx, r0.wwww
  31  mad r2.xy, r0.wwww, (1.2, 1.2, 0, 0), r2.xyxx
  32  samplel r2.xyzw, r2.xyxx, t0.xyzw, s0  ; extra=16385,0
  33  mov r0.z, r2.x
  34  samplel r2.xyzw, r1.yzyy, t0.xyzw, s0  ; extra=16385,0
  35  mov r0.x, r2.x
  36  mul r0.xyz, r0.xyzx, v7.xxxx
  37  mad r0.xyz, r0.xyzx, cb0[4].zzzz, v0.xyzx
  38  mul r2.xyzw, r0.yyyy, cb5[r1.x+1].xyzw
  39  mad r2.xyzw, cb5[r1.x].xyzw, r0.xxxx, r2.xyzw
  40  mad r0.xyzw, cb5[r1.x+2].xyzw, r0.zzzz, r2.xyzw
  41  add r2.xyzw, r0.xyzw, cb5[r1.x+3].xyzw
  42  mad r0.xyz, cb5[r1.x+3].xyzx, v0.wwww, r0.xyzx
  43  mul r3.xyzw, r2.yyyy, cb3[18].xyzw
  44  mad r3.xyzw, cb3[17].xyzw, r2.xxxx, r3.xyzw
  45  mad r3.xyzw, cb3[19].xyzw, r2.zzzz, r3.xyzw
  46  mad o0.xyzw, cb3[20].xyzw, r2.wwww, r3.xyzw
  47  mad o1.xy, v3.xyxx, cb0[8].xyxx, cb0[8].zwzz
  48  dp3 r2.x, v2.xyzx, cb5[r1.x+4].xyzx
  49  dp3 r2.y, v2.xyzx, cb5[r1.x+5].xyzx
  50  dp3 r2.z, v2.xyzx, cb5[r1.x+6].xyzx
  51  dp3 r0.w, r2.xyzx, r2.xyzx
  52  rsq r0.w, r0.w
  53  mul r1.xyz, r0.wwww, r2.xyzx
  54  mov o2.xyz, r1.xyzx
  55  mov o3.xyz, r0.xyzx
  56  add r2.xyzw, -r0.xxxx, cb2[3].xyzw
  57  add r3.xyzw, -r0.yyyy, cb2[4].xyzw
  58  add r0.xyzw, -r0.zzzz, cb2[5].xyzw
  59  mul r4.xyzw, r1.yyyy, r3.xyzw
  60  mul r3.xyzw, r3.xyzw, r3.xyzw
  61  mad r3.xyzw, r2.xyzw, r2.xyzw, r3.xyzw
  62  mad r2.xyzw, r2.xyzw, r1.xxxx, r4.xyzw
  63  mad r2.xyzw, r0.xyzw, r1.zzzz, r2.xyzw
  64  mad r0.xyzw, r0.xyzw, r0.xyzw, r3.xyzw
  65  max r0.xyzw, r0.xyzw, (1e-06, 1e-06, 1e-06, 1e-06)
  66  rsq r3.xyzw, r0.xyzw
  67  mad r0.xyzw, r0.xyzw, cb2[6].xyzw, (1, 1, 1, 1)
  68  div r0.xyzw, (1, 1, 1, 1), r0.xyzw
  69  mul r2.xyzw, r2.xyzw, r3.xyzw
  70  max r2.xyzw, r2.xyzw, (0, 0, 0, 0)
  71  mul r0.xyzw, r0.xyzw, r2.xyzw
  72  mul r2.xyz, r0.yyyy, cb2[8].xyzx
  73  mad r2.xyz, cb2[7].xyzx, r0.xxxx, r2.xyzx
  74  mad r0.xyz, cb2[9].xyzx, r0.zzzz, r2.xyzx
  75  mad r0.xyz, cb2[10].xyzx, r0.wwww, r0.xyzx
  76  mul r0.w, r1.y, r1.y
  77  mad r0.w, r1.x, r1.x, -r0.w
  78  mul r1.xyzw, r1.yzzx, r1.xyzz
  79  dp4 r2.x, cb2[42].xyzw, r1.xyzw
  80  dp4 r2.y, cb2[43].xyzw, r1.xyzw
  81  dp4 r2.z, cb2[44].xyzw, r1.xyzw
  82  mad r1.xyz, cb2[45].xyzx, r0.wwww, r2.xyzx
  83  add o4.xyz, r0.xyzx, r1.xyzx
  84  mov o5.xyzw, (0, 0, 0, 0)
  85  mov o6.x, v8.x
  86  ret
# instructions=87 raw_fallback=0 declared_len=645
