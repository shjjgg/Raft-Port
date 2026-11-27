# Grass.p0.31.dxbc  program_type=0 sm4.0 dwords=710
   0  dclconstantbuffer cb0[12].xyzw
   1  dclconstantbuffer cb1[5].xyzw
   2  dclconstantbuffer cb2[47].xyzw
   3  dclconstantbuffer cb3[7].xyzw
   4  dclsampler s0
   5  dclsampler s1
   6  dclsampler s2
   7  dclsampler s3
   8  dclresource t0  ; extra=21845
   9  dclresource t1  ; extra=21845
  10  dclresource t2  ; extra=21845
  11  dclresource sat t3  ; extra=21845
  12  dclinputps v1.xy
  13  dclinputps v2.xyz
  14  dclinputps v3.xyz
  15  dcloutput o0.xyzw
  16  dcltemps   ; extra=6
  17  add r0.xyz, -v3.xyzx, cb2[0].xyzx
  18  dp3 r0.w, r0.xyzx, r0.xyzx
  19  rsq r0.w, r0.w
  20  mul r1.xyz, r0.wwww, r0.xyzx
  21  add r2.xyz, -v3.xyzx, cb1[4].xyzx
  22  dp3 r1.w, r2.xyzx, r2.xyzx
  23  rsq r1.w, r1.w
  24  mul r2.xyz, r1.wwww, r2.xyzx
  25  mad r3.xy, v1.xyxx, cb0[9].xyxx, cb0[9].zwzz
  26  sample r3.xyzw, r3.xyxx, t0.xyzw, s3
  27  mul r3.xyz, r3.xyzx, cb0[10].xyzx
  28  add r1.w, r3.w, -cb0[11].x
  29  lt r1.w, r1.w, (0)
  30  discard r1.w
  31  mul r4.xyzw, v3.yyyy, cb0[5].xyzw
  32  mad r4.xyzw, cb0[4].xyzw, v3.xxxx, r4.xyzw
  33  mad r4.xyzw, cb0[6].xyzw, v3.zzzz, r4.xyzw
  34  add r4.xyzw, r4.xyzw, cb0[7].xyzw
  35  eq r1.w, cb3[0].x, (1)
  36  if r1.w
  37  eq r1.w, cb3[0].y, (1)
  38  mul r5.xyz, v3.yyyy, cb3[2].xyzx
  39  mad r5.xyz, cb3[1].xyzx, v3.xxxx, r5.xyzx
  40  mad r5.xyz, cb3[3].xyzx, v3.zzzz, r5.xyzx
  41  add r5.xyz, r5.xyzx, cb3[4].xyzx
  42  movc r5.xyz, r1.wwww, r5.xyzx, v3.xyzx
  43  add r5.xyz, r5.xyzx, -cb3[6].xyzx
  44  mul r5.yzw, r5.xxyz, cb3[5].xxyz
  45  mad r1.w, r5.y, (0.25), (0.75)
  46  mad r2.w, cb3[0].z, (0.5), (0.75)
  47  max r5.x, r1.w, r2.w
  48  sample r5.xyzw, r5.xzwx, t3.xyzw, s0
  49  else
  50  mov r5.xyzw, (1, 1, 1, 1)
  51  endif
  52  dp4 sat r1.w, r5.xyzw, cb2[46].xyzw
  53  lt r2.w, (0), r4.z
  54  and r2.w, r2.w, (1)
  55  div r5.xy, r4.xyxx, r4.wwww
  56  add r5.xy, r5.xyxx, (0.5, 0.5, 0, 0)
  57  sample r5.xyzw, r5.xyxx, t1.xyzw, s1
  58  mul r2.w, r2.w, r5.w
  59  dp3 r3.w, r4.xyzx, r4.xyzx
  60  sample r4.xyzw, r3.wwww, t2.xyzw, s2
  61  mul r2.w, r2.w, r4.x
  62  mul r1.w, r1.w, r2.w
  63  mul r4.xyz, r1.wwww, cb0[2].xyzx
  64  dp3 r1.w, v2.xyzx, v2.xyzx
  65  rsq r1.w, r1.w
  66  mul r5.xyz, r1.wwww, v2.xyzx
  67  mul r3.xyz, r3.xyzx, (0.96, 0.96, 0.96, 0)
  68  mad r0.xyz, r0.xyzx, r0.wwww, r2.xyzx
  69  dp3 r0.w, r0.xyzx, r0.xyzx
  70  max r0.w, r0.w, (0.001)
  71  rsq r0.w, r0.w
  72  mul r0.xyz, r0.wwww, r0.xyzx
  73  dp3 r0.w, r5.xyzx, r2.xyzx
  74  dp3 sat r1.w, r5.xyzx, r1.xyzx
  75  dp3 sat r0.x, r1.xyzx, r0.xyzx
  76  dp2 r0.y, r0.xxxx, r0.xxxx
  77  add r0.y, r0.y, (-0.5)
  78  add r0.z, -r1.w, (1)
  79  mul r1.x, r0.z, r0.z
  80  mul r1.x, r1.x, r1.x
  81  mul r0.z, r0.z, r1.x
  82  mad r0.z, r0.y, r0.z, (1)
  83  add r1.x, -absr0.w, (1)
  84  mul r1.y, r1.x, r1.x
  85  mul r1.y, r1.y, r1.y
  86  mul r1.x, r1.x, r1.y
  87  mad r0.y, r0.y, r1.x, (1)
  88  mul r0.y, r0.y, r0.z
  89  add r0.z, absr0.w, r1.w
  90  add r0.z, r0.z, (1e-05)
  91  div r0.z, (0.5), r0.z
  92  mul r0.z, r0.z, (1)
  93  mul r0.yz, r1.wwww, r0.yyzy
  94  mul r1.xyz, r0.yyyy, r4.xyzx
  95  mul r0.yzw, r4.xxyz, r0.zzzz
  96  add r0.x, -r0.x, (1)
  97  mul r1.w, r0.x, r0.x
  98  mul r1.w, r1.w, r1.w
  99  mul r0.x, r0.x, r1.w
 100  mad r0.x, r0.x, (0.96), (0.04)
 101  mul r0.xyz, r0.xxxx, r0.yzwy
 102  mad o0.xyz, r3.xyzx, r1.xyzx, r0.xyzx
 103  mov o0.w, (1)
 104  ret
# instructions=105 raw_fallback=0 declared_len=710
