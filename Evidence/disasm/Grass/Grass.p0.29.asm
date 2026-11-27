# Grass.p0.29.dxbc  program_type=0 sm4.0 dwords=649
   0  dclconstantbuffer cb0[12].xyzw
   1  dclconstantbuffer cb1[5].xyzw
   2  dclconstantbuffer cb2[47].xyzw
   3  dclconstantbuffer cb3[7].xyzw
   4  dclsampler s0
   5  dclsampler s1
   6  dclsampler s2
   7  dclresource t0  ; extra=21845
   8  dclresource t1  ; extra=21845
   9  dclresource sat t2  ; extra=21845
  10  dclinputps v1.xy
  11  dclinputps v2.xyz
  12  dclinputps v3.xyz
  13  dcloutput o0.xyzw
  14  dcltemps   ; extra=6
  15  add r0.xyz, -v3.xyzx, cb2[0].xyzx
  16  dp3 r0.w, r0.xyzx, r0.xyzx
  17  rsq r0.w, r0.w
  18  mul r1.xyz, r0.wwww, r0.xyzx
  19  add r2.xyz, -v3.xyzx, cb1[4].xyzx
  20  dp3 r1.w, r2.xyzx, r2.xyzx
  21  rsq r1.w, r1.w
  22  mul r2.xyz, r1.wwww, r2.xyzx
  23  mad r3.xy, v1.xyxx, cb0[9].xyxx, cb0[9].zwzz
  24  sample r3.xyzw, r3.xyxx, t0.xyzw, s2
  25  mul r3.xyz, r3.xyzx, cb0[10].xyzx
  26  add r1.w, r3.w, -cb0[11].x
  27  lt r1.w, r1.w, (0)
  28  discard r1.w
  29  mul r4.xyz, v3.yyyy, cb0[5].xyzx
  30  mad r4.xyz, cb0[4].xyzx, v3.xxxx, r4.xyzx
  31  mad r4.xyz, cb0[6].xyzx, v3.zzzz, r4.xyzx
  32  add r4.xyz, r4.xyzx, cb0[7].xyzx
  33  eq r1.w, cb3[0].x, (1)
  34  if r1.w
  35  eq r1.w, cb3[0].y, (1)
  36  mul r5.xyz, v3.yyyy, cb3[2].xyzx
  37  mad r5.xyz, cb3[1].xyzx, v3.xxxx, r5.xyzx
  38  mad r5.xyz, cb3[3].xyzx, v3.zzzz, r5.xyzx
  39  add r5.xyz, r5.xyzx, cb3[4].xyzx
  40  movc r5.xyz, r1.wwww, r5.xyzx, v3.xyzx
  41  add r5.xyz, r5.xyzx, -cb3[6].xyzx
  42  mul r5.yzw, r5.xxyz, cb3[5].xxyz
  43  mad r1.w, r5.y, (0.25), (0.75)
  44  mad r2.w, cb3[0].z, (0.5), (0.75)
  45  max r5.x, r1.w, r2.w
  46  sample r5.xyzw, r5.xzwx, t2.xyzw, s0
  47  else
  48  mov r5.xyzw, (1, 1, 1, 1)
  49  endif
  50  dp4 sat r1.w, r5.xyzw, cb2[46].xyzw
  51  dp3 r2.w, r4.xyzx, r4.xyzx
  52  sample r4.xyzw, r2.wwww, t1.xyzw, s1
  53  mul r1.w, r1.w, r4.x
  54  mul r4.xyz, r1.wwww, cb0[2].xyzx
  55  dp3 r1.w, v2.xyzx, v2.xyzx
  56  rsq r1.w, r1.w
  57  mul r5.xyz, r1.wwww, v2.xyzx
  58  mul r3.xyz, r3.xyzx, (0.96, 0.96, 0.96, 0)
  59  mad r0.xyz, r0.xyzx, r0.wwww, r2.xyzx
  60  dp3 r0.w, r0.xyzx, r0.xyzx
  61  max r0.w, r0.w, (0.001)
  62  rsq r0.w, r0.w
  63  mul r0.xyz, r0.wwww, r0.xyzx
  64  dp3 r0.w, r5.xyzx, r2.xyzx
  65  dp3 sat r1.w, r5.xyzx, r1.xyzx
  66  dp3 sat r0.x, r1.xyzx, r0.xyzx
  67  dp2 r0.y, r0.xxxx, r0.xxxx
  68  add r0.y, r0.y, (-0.5)
  69  add r0.z, -r1.w, (1)
  70  mul r1.x, r0.z, r0.z
  71  mul r1.x, r1.x, r1.x
  72  mul r0.z, r0.z, r1.x
  73  mad r0.z, r0.y, r0.z, (1)
  74  add r1.x, -absr0.w, (1)
  75  mul r1.y, r1.x, r1.x
  76  mul r1.y, r1.y, r1.y
  77  mul r1.x, r1.x, r1.y
  78  mad r0.y, r0.y, r1.x, (1)
  79  mul r0.y, r0.y, r0.z
  80  add r0.z, absr0.w, r1.w
  81  add r0.z, r0.z, (1e-05)
  82  div r0.z, (0.5), r0.z
  83  mul r0.z, r0.z, (1)
  84  mul r0.yz, r1.wwww, r0.yyzy
  85  mul r1.xyz, r0.yyyy, r4.xyzx
  86  mul r0.yzw, r4.xxyz, r0.zzzz
  87  add r0.x, -r0.x, (1)
  88  mul r1.w, r0.x, r0.x
  89  mul r1.w, r1.w, r1.w
  90  mul r0.x, r0.x, r1.w
  91  mad r0.x, r0.x, (0.96), (0.04)
  92  mul r0.xyz, r0.xxxx, r0.yzwy
  93  mad o0.xyz, r3.xyzx, r1.xyzx, r0.xyzx
  94  mov o0.w, (1)
  95  ret
# instructions=96 raw_fallback=0 declared_len=649
