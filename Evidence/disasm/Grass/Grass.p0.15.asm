# Grass.p0.15.dxbc  program_type=1 sm4.0 dwords=699
   0  dclconstantbuffer cb0[9].xyzw
   1  dclconstantbuffer cb1[6].xyzw
   2  dclconstantbuffer cb2[11].xyzw
   3  dclconstantbuffer cb3[21].xyzw
   4  dclconstantbuffer cb4[1].xyzw
   5  dclconstantbuffer cb5[15].xyzw
   6  dclconstantbuffer cb6[14].xyzw
   7  dclsampler s0
   8  dclresource t0  ; extra=21845
   9  dclinput v0.xyzw
  10  dclinput v2.xyz
  11  dclinput v3.xy
  12  dclinput v7.x
  13  dclinputsgv v8.x  ; extra=8
  14  dcloutputsiv o0.xyzw  ; extra=1
  15  dcloutput o1.xy
  16  dcloutput o2.xyz
  17  dcloutput o3.xyz
  18  dcloutput o4.xyz
  19  dcloutput o5.xyzw
  20  dcloutput o6.x
  21  dcltemps   ; extra=7
  22  mov r0.y, (0)
  23  mul r0.w, cb0[4].y, cb1[0].y
  24  iadd r1.x, v8.x, cb4[0].x
  25  ishl r1.y, r1.x, (3)
  26  imul null, r1.x, r1.x  ; extra=16385,7
  27  mul r1.zw, v0.yyyy, cb5[r1.y+1].xxxz
  28  mad r1.zw, cb5[r1.y].xxxz, v0.xxxx, r1.zzzw
  29  mad r1.zw, cb5[r1.y+2].xxxz, v0.zzzz, r1.zzzw
  30  mad r1.zw, cb5[r1.y+3].xxxz, v0.wwww, r1.zzzw
  31  mul r2.xy, r1.zwzz, cb0[4].xxxx
  32  mad r1.zw, r1.zzzw, cb0[4].xxxx, r0.wwww
  33  mad r2.xy, r0.wwww, (1.2, 1.2, 0, 0), r2.xyxx
  34  samplel r2.xyzw, r2.xyxx, t0.xyzw, s0  ; extra=16385,0
  35  mov r0.z, r2.x
  36  samplel r2.xyzw, r1.zwzz, t0.xyzw, s0  ; extra=16385,0
  37  mov r0.x, r2.x
  38  mul r0.xyz, r0.xyzx, v7.xxxx
  39  mad r0.xyz, r0.xyzx, cb0[4].zzzz, v0.xyzx
  40  mul r2.xyzw, r0.yyyy, cb5[r1.y+1].xyzw
  41  mad r2.xyzw, cb5[r1.y].xyzw, r0.xxxx, r2.xyzw
  42  mad r0.xyzw, cb5[r1.y+2].xyzw, r0.zzzz, r2.xyzw
  43  add r2.xyzw, r0.xyzw, cb5[r1.y+3].xyzw
  44  mad r0.xyz, cb5[r1.y+3].xyzx, v0.wwww, r0.xyzx
  45  mul r3.xyzw, r2.yyyy, cb3[18].xyzw
  46  mad r3.xyzw, cb3[17].xyzw, r2.xxxx, r3.xyzw
  47  mad r3.xyzw, cb3[19].xyzw, r2.zzzz, r3.xyzw
  48  mad r2.xyzw, cb3[20].xyzw, r2.wwww, r3.xyzw
  49  mov o0.xyzw, r2.xyzw
  50  mad o1.xy, v3.xyxx, cb0[8].xyxx, cb0[8].zwzz
  51  dp3 r3.x, v2.xyzx, cb5[r1.y+4].xyzx
  52  dp3 r3.y, v2.xyzx, cb5[r1.y+5].xyzx
  53  dp3 r3.z, v2.xyzx, cb5[r1.y+6].xyzx
  54  dp3 r0.w, r3.xyzx, r3.xyzx
  55  rsq r0.w, r0.w
  56  mul r1.yzw, r0.wwww, r3.xxyz
  57  mov o2.xyz, r1.yzwy
  58  mov o3.xyz, r0.xyzx
  59  mul r0.w, r1.z, r1.z
  60  mad r0.w, r1.y, r1.y, -r0.w
  61  mul r3.xyzw, r1.zwwy, r1.yzww
  62  dp4 r4.x, cb6[r1.x+3].xyzw, r3.xyzw
  63  dp4 r4.y, cb6[r1.x+4].xyzw, r3.xyzw
  64  dp4 r4.z, cb6[r1.x+5].xyzw, r3.xyzw
  65  mad r3.xyz, cb6[r1.x+6].xyzx, r0.wwww, r4.xyzx
  66  add r4.xyzw, -r0.xxxx, cb2[3].xyzw
  67  add r5.xyzw, -r0.yyyy, cb2[4].xyzw
  68  add r0.xyzw, -r0.zzzz, cb2[5].xyzw
  69  mul r6.xyzw, r1.zzzz, r5.xyzw
  70  mul r5.xyzw, r5.xyzw, r5.xyzw
  71  mad r5.xyzw, r4.xyzw, r4.xyzw, r5.xyzw
  72  mad r4.xyzw, r4.xyzw, r1.yyyy, r6.xyzw
  73  mad r1.xyzw, r0.xyzw, r1.wwww, r4.xyzw
  74  mad r0.xyzw, r0.xyzw, r0.xyzw, r5.xyzw
  75  max r0.xyzw, r0.xyzw, (1e-06, 1e-06, 1e-06, 1e-06)
  76  rsq r4.xyzw, r0.xyzw
  77  mad r0.xyzw, r0.xyzw, cb2[6].xyzw, (1, 1, 1, 1)
  78  div r0.xyzw, (1, 1, 1, 1), r0.xyzw
  79  mul r1.xyzw, r1.xyzw, r4.xyzw
  80  max r1.xyzw, r1.xyzw, (0, 0, 0, 0)
  81  mul r0.xyzw, r0.xyzw, r1.xyzw
  82  mul r1.xyz, r0.yyyy, cb2[8].xyzx
  83  mad r1.xyz, cb2[7].xyzx, r0.xxxx, r1.xyzx
  84  mad r0.xyz, cb2[9].xyzx, r0.zzzz, r1.xyzx
  85  mad r0.xyz, cb2[10].xyzx, r0.wwww, r0.xyzx
  86  add o4.xyz, r3.xyzx, r0.xyzx
  87  mul r0.x, r2.y, cb1[5].x
  88  mul r0.w, r0.x, (0.5)
  89  mul r0.xz, r2.xxwx, (0.5, 0, 0.5, 0)
  90  mov o5.zw, r2.zzzw
  91  add o5.xy, r0.zzzz, r0.xwxx
  92  mov o6.x, v8.x
  93  ret
# instructions=94 raw_fallback=0 declared_len=699
