# Grass.p0.33.dxbc  program_type=0 sm4.0 dwords=617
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
  14  dcltemps   ; extra=5
  15  add r0.xyz, -v3.xyzx, cb1[4].xyzx
  16  dp3 r0.w, r0.xyzx, r0.xyzx
  17  rsq r0.w, r0.w
  18  mul r1.xyz, r0.wwww, r0.xyzx
  19  mad r2.xy, v1.xyxx, cb0[9].xyxx, cb0[9].zwzz
  20  sample r2.xyzw, r2.xyxx, t0.xyzw, s2
  21  mul r2.xyz, r2.xyzx, cb0[10].xyzx
  22  add r1.w, r2.w, -cb0[11].x
  23  lt r1.w, r1.w, (0)
  24  discard r1.w
  25  mul r3.xy, v3.yyyy, cb0[5].xyxx
  26  mad r3.xy, cb0[4].xyxx, v3.xxxx, r3.xyxx
  27  mad r3.xy, cb0[6].xyxx, v3.zzzz, r3.xyxx
  28  add r3.xy, r3.xyxx, cb0[7].xyxx
  29  eq r1.w, cb3[0].x, (1)
  30  if r1.w
  31  eq r1.w, cb3[0].y, (1)
  32  mul r4.xyz, v3.yyyy, cb3[2].xyzx
  33  mad r4.xyz, cb3[1].xyzx, v3.xxxx, r4.xyzx
  34  mad r4.xyz, cb3[3].xyzx, v3.zzzz, r4.xyzx
  35  add r4.xyz, r4.xyzx, cb3[4].xyzx
  36  movc r4.xyz, r1.wwww, r4.xyzx, v3.xyzx
  37  add r4.xyz, r4.xyzx, -cb3[6].xyzx
  38  mul r4.yzw, r4.xxyz, cb3[5].xxyz
  39  mad r1.w, r4.y, (0.25), (0.75)
  40  mad r2.w, cb3[0].z, (0.5), (0.75)
  41  max r4.x, r1.w, r2.w
  42  sample r4.xyzw, r4.xzwx, t2.xyzw, s0
  43  else
  44  mov r4.xyzw, (1, 1, 1, 1)
  45  endif
  46  dp4 sat r1.w, r4.xyzw, cb2[46].xyzw
  47  sample r3.xyzw, r3.xyxx, t1.xyzw, s1
  48  mul r1.w, r1.w, r3.w
  49  mul r3.xyz, r1.wwww, cb0[2].xyzx
  50  dp3 r1.w, v2.xyzx, v2.xyzx
  51  rsq r1.w, r1.w
  52  mul r4.xyz, r1.wwww, v2.xyzx
  53  mul r2.xyz, r2.xyzx, (0.96, 0.96, 0.96, 0)
  54  mad r0.xyz, r0.xyzx, r0.wwww, cb2[0].xyzx
  55  dp3 r0.w, r0.xyzx, r0.xyzx
  56  max r0.w, r0.w, (0.001)
  57  rsq r0.w, r0.w
  58  mul r0.xyz, r0.wwww, r0.xyzx
  59  dp3 r0.w, r4.xyzx, r1.xyzx
  60  dp3 sat r1.x, r4.xyzx, cb2[0].xyzx
  61  dp3 sat r0.x, cb2[0].xyzx, r0.xyzx
  62  dp2 r0.y, r0.xxxx, r0.xxxx
  63  add r0.y, r0.y, (-0.5)
  64  add r0.z, -r1.x, (1)
  65  mul r1.y, r0.z, r0.z
  66  mul r1.y, r1.y, r1.y
  67  mul r0.z, r0.z, r1.y
  68  mad r0.z, r0.y, r0.z, (1)
  69  add r1.y, -absr0.w, (1)
  70  mul r1.z, r1.y, r1.y
  71  mul r1.z, r1.z, r1.z
  72  mul r1.y, r1.y, r1.z
  73  mad r0.y, r0.y, r1.y, (1)
  74  mul r0.y, r0.y, r0.z
  75  add r0.z, absr0.w, r1.x
  76  add r0.z, r0.z, (1e-05)
  77  div r0.z, (0.5), r0.z
  78  mul r0.z, r0.z, (1)
  79  mul r0.yz, r1.xxxx, r0.yyzy
  80  mul r1.xyz, r0.yyyy, r3.xyzx
  81  mul r0.yzw, r3.xxyz, r0.zzzz
  82  add r0.x, -r0.x, (1)
  83  mul r1.w, r0.x, r0.x
  84  mul r1.w, r1.w, r1.w
  85  mul r0.x, r0.x, r1.w
  86  mad r0.x, r0.x, (0.96), (0.04)
  87  mul r0.xyz, r0.xxxx, r0.yzwy
  88  mad o0.xyz, r2.xyzx, r1.xyzx, r0.xyzx
  89  mov o0.w, (1)
  90  ret
# instructions=91 raw_fallback=0 declared_len=617
