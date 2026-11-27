# Grass.p0.30.dxbc  program_type=0 sm4.0 dwords=558
   0  dclconstantbuffer cb0[8].xyzw
   1  dclconstantbuffer cb1[5].xyzw
   2  dclconstantbuffer cb2[47].xyzw
   3  dclconstantbuffer cb3[7].xyzw
   4  dclsampler s0
   5  dclsampler s1
   6  dclresource t0  ; extra=21845
   7  dclresource sat t1  ; extra=21845
   8  dclinputps v1.xy
   9  dclinputps v2.xyz
  10  dclinputps v3.xyz
  11  dcloutput o0.xyzw
  12  dcltemps   ; extra=5
  13  add r0.xyz, -v3.xyzx, cb1[4].xyzx
  14  dp3 r0.w, r0.xyzx, r0.xyzx
  15  rsq r0.w, r0.w
  16  mul r1.xyz, r0.wwww, r0.xyzx
  17  mad r2.xy, v1.xyxx, cb0[5].xyxx, cb0[5].zwzz
  18  sample r2.xyzw, r2.xyxx, t0.xyzw, s1
  19  mul r2.xyz, r2.xyzx, cb0[6].xyzx
  20  add r1.w, r2.w, -cb0[7].x
  21  lt r1.w, r1.w, (0)
  22  discard r1.w
  23  eq r1.w, cb3[0].x, (1)
  24  if r1.w
  25  eq r1.w, cb3[0].y, (1)
  26  mul r3.xyz, v3.yyyy, cb3[2].xyzx
  27  mad r3.xyz, cb3[1].xyzx, v3.xxxx, r3.xyzx
  28  mad r3.xyz, cb3[3].xyzx, v3.zzzz, r3.xyzx
  29  add r3.xyz, r3.xyzx, cb3[4].xyzx
  30  movc r3.xyz, r1.wwww, r3.xyzx, v3.xyzx
  31  add r3.xyz, r3.xyzx, -cb3[6].xyzx
  32  mul r3.yzw, r3.xxyz, cb3[5].xxyz
  33  mad r1.w, r3.y, (0.25), (0.75)
  34  mad r2.w, cb3[0].z, (0.5), (0.75)
  35  max r3.x, r1.w, r2.w
  36  sample r3.xyzw, r3.xzwx, t1.xyzw, s0
  37  else
  38  mov r3.xyzw, (1, 1, 1, 1)
  39  endif
  40  dp4 sat r1.w, r3.xyzw, cb2[46].xyzw
  41  mul r3.xyz, r1.wwww, cb0[2].xyzx
  42  dp3 r1.w, v2.xyzx, v2.xyzx
  43  rsq r1.w, r1.w
  44  mul r4.xyz, r1.wwww, v2.xyzx
  45  mul r2.xyz, r2.xyzx, (0.96, 0.96, 0.96, 0)
  46  mad r0.xyz, r0.xyzx, r0.wwww, cb2[0].xyzx
  47  dp3 r0.w, r0.xyzx, r0.xyzx
  48  max r0.w, r0.w, (0.001)
  49  rsq r0.w, r0.w
  50  mul r0.xyz, r0.wwww, r0.xyzx
  51  dp3 r0.w, r4.xyzx, r1.xyzx
  52  dp3 sat r1.x, r4.xyzx, cb2[0].xyzx
  53  dp3 sat r0.x, cb2[0].xyzx, r0.xyzx
  54  dp2 r0.y, r0.xxxx, r0.xxxx
  55  add r0.y, r0.y, (-0.5)
  56  add r0.z, -r1.x, (1)
  57  mul r1.y, r0.z, r0.z
  58  mul r1.y, r1.y, r1.y
  59  mul r0.z, r0.z, r1.y
  60  mad r0.z, r0.y, r0.z, (1)
  61  add r1.y, -absr0.w, (1)
  62  mul r1.z, r1.y, r1.y
  63  mul r1.z, r1.z, r1.z
  64  mul r1.y, r1.y, r1.z
  65  mad r0.y, r0.y, r1.y, (1)
  66  mul r0.y, r0.y, r0.z
  67  add r0.z, absr0.w, r1.x
  68  add r0.z, r0.z, (1e-05)
  69  div r0.z, (0.5), r0.z
  70  mul r0.z, r0.z, (1)
  71  mul r0.yz, r1.xxxx, r0.yyzy
  72  mul r1.xyz, r0.yyyy, r3.xyzx
  73  mul r0.yzw, r3.xxyz, r0.zzzz
  74  add r0.x, -r0.x, (1)
  75  mul r1.w, r0.x, r0.x
  76  mul r1.w, r1.w, r1.w
  77  mul r0.x, r0.x, r1.w
  78  mad r0.x, r0.x, (0.96), (0.04)
  79  mul r0.xyz, r0.xxxx, r0.yzwy
  80  mad o0.xyz, r2.xyzx, r1.xyzx, r0.xyzx
  81  mov o0.w, (1)
  82  ret
# instructions=83 raw_fallback=0 declared_len=558
