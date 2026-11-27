# Grass.p0.16.dxbc  program_type=0 sm4.0 dwords=1264
   0  dclconstantbuffer cb0[8].xyzw
   1  dclconstantbuffer cb1[5].xyzw
   2  dclconstantbuffer cb2[47].xyzw
   3  dclconstantbuffer cb3[8].xyzw
   4  dclconstantbuffer cb4[7].xyzw
   5  dclsampler s0
   6  dclsampler s1
   7  dclsampler s2
   8  dclresource t0  ; extra=21845
   9  dclresource sat t1  ; extra=21845
  10  dclresource sat t2  ; extra=21845
  11  dclresource sat t3  ; extra=21845
  12  dclinputps v1.xy
  13  dclinputps v2.xyz
  14  dclinputps v3.xyz
  15  dclinputps v4.xyz
  16  dcloutput o0.xyzw
  17  dcltemps   ; extra=12
  18  add r0.xyz, -v3.xyzx, cb1[4].xyzx
  19  dp3 r0.w, r0.xyzx, r0.xyzx
  20  rsq r0.w, r0.w
  21  mul r1.xyz, r0.wwww, r0.xyzx
  22  mad r2.xy, v1.xyxx, cb0[5].xyxx, cb0[5].zwzz
  23  sample r2.xyzw, r2.xyxx, t0.xyzw, s2
  24  mul r2.xyz, r2.xyzx, cb0[6].xyzx
  25  add r1.w, r2.w, -cb0[7].x
  26  lt r1.w, r1.w, (0)
  27  discard r1.w
  28  eq r1.w, cb4[0].x, (1)
  29  if r1.w
  30  eq r2.w, cb4[0].y, (1)
  31  mul r3.xyz, v3.yyyy, cb4[2].xyzx
  32  mad r3.xyz, cb4[1].xyzx, v3.xxxx, r3.xyzx
  33  mad r3.xyz, cb4[3].xyzx, v3.zzzz, r3.xyzx
  34  add r3.xyz, r3.xyzx, cb4[4].xyzx
  35  movc r3.xyz, r2.wwww, r3.xyzx, v3.xyzx
  36  add r3.xyz, r3.xyzx, -cb4[6].xyzx
  37  mul r3.yzw, r3.xxyz, cb4[5].xxyz
  38  mad r2.w, r3.y, (0.25), (0.75)
  39  mad r3.y, cb4[0].z, (0.5), (0.75)
  40  max r3.x, r2.w, r3.y
  41  sample r3.xyzw, r3.xzwx, t3.xyzw, s1
  42  else
  43  mov r3.xyzw, (1, 1, 1, 1)
  44  endif
  45  dp4 sat r2.w, r3.xyzw, cb2[46].xyzw
  46  dp3 r3.x, -r1.xyzx, v2.xyzx
  47  add r3.x, r3.x, r3.x
  48  mad r3.xyz, v2.xyzx, -r3.xxxx, -r1.xyzx
  49  mul r4.xyz, r2.wwww, cb0[2].xyzx
  50  if r1.w
  51  eq r1.w, cb4[0].y, (1)
  52  mul r5.xyz, v3.yyyy, cb4[2].xyzx
  53  mad r5.xyz, cb4[1].xyzx, v3.xxxx, r5.xyzx
  54  mad r5.xyz, cb4[3].xyzx, v3.zzzz, r5.xyzx
  55  add r5.xyz, r5.xyzx, cb4[4].xyzx
  56  movc r5.xyz, r1.wwww, r5.xyzx, v3.xyzx
  57  add r5.xyz, r5.xyzx, -cb4[6].xyzx
  58  mul r5.yzw, r5.xxyz, cb4[5].xxyz
  59  mul r1.w, r5.y, (0.25)
  60  mul r2.w, cb4[0].z, (0.5)
  61  mad r3.w, -cb4[0].z, (0.5), (0.25)
  62  max r1.w, r1.w, r2.w
  63  min r5.x, r3.w, r1.w
  64  sample r6.xyzw, r5.xzwx, t3.xyzw, s1
  65  add r7.xyz, r5.xzwx, (0.25, 0, 0, 0)
  66  sample r7.xyzw, r7.xyzx, t3.xyzw, s1
  67  add r5.xyz, r5.xzwx, (0.5, 0, 0, 0)
  68  sample r5.xyzw, r5.xyzx, t3.xyzw, s1
  69  mov r8.xyz, v2.xyzx
  70  mov r8.w, (1)
  71  dp4 r6.x, r6.xyzw, r8.xyzw
  72  dp4 r6.y, r7.xyzw, r8.xyzw
  73  dp4 r6.z, r5.xyzw, r8.xyzw
  74  else
  75  mov r5.xyz, v2.xyzx
  76  mov r5.w, (1)
  77  dp4 r6.x, cb2[39].xyzw, r5.xyzw
  78  dp4 r6.y, cb2[40].xyzw, r5.xyzw
  79  dp4 r6.z, cb2[41].xyzw, r5.xyzw
  80  endif
  81  add r5.xyz, r6.xyzx, v4.xyzx
  82  max r5.xyz, r5.xyzx, (0, 0, 0, 0)
  83  lt r1.w, (0), cb3[2].w
  84  if r1.w
  85  dp3 r1.w, r3.xyzx, r3.xyzx
  86  rsq r1.w, r1.w
  87  mul r6.xyz, r1.wwww, r3.xyzx
  88  add r7.xyz, -v3.xyzx, cb3[0].xyzx
  89  div r7.xyz, r7.xyzx, r6.xyzx
  90  add r8.xyz, -v3.xyzx, cb3[1].xyzx
  91  div r8.xyz, r8.xyzx, r6.xyzx
  92  lt r9.xyz, (0, 0, 0, 0), r6.xyzx
  93  movc r7.xyz, r9.xyzx, r7.xyzx, r8.xyzx
  94  min r1.w, r7.y, r7.x
  95  min r1.w, r7.z, r1.w
  96  add r7.xyz, v3.xyzx, -cb3[2].xyzx
  97  mad r6.xyz, r6.xyzx, r1.wwww, r7.xyzx
  98  else
  99  mov r6.xyz, r3.xyzx
 100  endif
 101  samplel r6.xyzw, r6.xyzx, t1.xyzw, s0  ; extra=16385,1086324736
 102  add r1.w, r6.w, (-1)
 103  mad r1.w, cb3[3].w, r1.w, (1)
 104  log r1.w, r1.w
 105  mul r1.w, r1.w, cb3[3].y
 106  exp r1.w, r1.w
 107  mul r1.w, r1.w, cb3[3].x
 108  mul r7.xyz, r6.xyzx, r1.wwww
 109  lt r2.w, cb3[1].w, (0.99999)
 110  if r2.w
 111  lt r2.w, (0), cb3[6].w
 112  if r2.w
 113  dp3 r2.w, r3.xyzx, r3.xyzx
 114  rsq r2.w, r2.w
 115  mul r8.xyz, r2.wwww, r3.xyzx
 116  add r9.xyz, -v3.xyzx, cb3[4].xyzx
 117  div r9.xyz, r9.xyzx, r8.xyzx
 118  add r10.xyz, -v3.xyzx, cb3[5].xyzx
 119  div r10.xyz, r10.xyzx, r8.xyzx
 120  lt r11.xyz, (0, 0, 0, 0), r8.xyzx
 121  movc r9.xyz, r11.xyzx, r9.xyzx, r10.xyzx
 122  min r2.w, r9.y, r9.x
 123  min r2.w, r9.z, r2.w
 124  add r9.xyz, v3.xyzx, -cb3[6].xyzx
 125  mad r3.xyz, r8.xyzx, r2.wwww, r9.xyzx
 126  endif
 127  samplel r3.xyzw, r3.xyzx, t2.xyzw, s0  ; extra=16385,1086324736
 128  add r2.w, r3.w, (-1)
 129  mad r2.w, cb3[7].w, r2.w, (1)
 130  log r2.w, r2.w
 131  mul r2.w, r2.w, cb3[7].y
 132  exp r2.w, r2.w
 133  mul r2.w, r2.w, cb3[7].x
 134  mul r3.xyz, r3.xyzx, r2.wwww
 135  mad r6.xyz, r1.wwww, r6.xyzx, -r3.xyzx
 136  mad r7.xyz, cb3[1].wwww, r6.xyzx, r3.xyzx
 137  endif
 138  dp3 r1.w, v2.xyzx, v2.xyzx
 139  rsq r1.w, r1.w
 140  mul r3.xyz, r1.wwww, v2.xyzx
 141  mul r2.xyz, r2.xyzx, (0.96, 0.96, 0.96, 0)
 142  mad r0.xyz, r0.xyzx, r0.wwww, cb2[0].xyzx
 143  dp3 r0.w, r0.xyzx, r0.xyzx
 144  max r0.w, r0.w, (0.001)
 145  rsq r0.w, r0.w
 146  mul r0.xyz, r0.wwww, r0.xyzx
 147  dp3 r0.w, r3.xyzx, r1.xyzx
 148  dp3 sat r1.x, r3.xyzx, cb2[0].xyzx
 149  dp3 sat r0.x, cb2[0].xyzx, r0.xyzx
 150  dp2 r0.y, r0.xxxx, r0.xxxx
 151  add r0.y, r0.y, (-0.5)
 152  add r0.z, -r1.x, (1)
 153  mul r1.y, r0.z, r0.z
 154  mul r1.y, r1.y, r1.y
 155  mul r0.z, r0.z, r1.y
 156  mad r0.z, r0.y, r0.z, (1)
 157  add r1.y, -absr0.w, (1)
 158  mul r1.z, r1.y, r1.y
 159  mul r1.z, r1.z, r1.z
 160  mul r1.y, r1.y, r1.z
 161  mad r0.y, r0.y, r1.y, (1)
 162  mul r0.y, r0.y, r0.z
 163  add r0.z, absr0.w, r1.x
 164  add r0.z, r0.z, (1e-05)
 165  div r0.z, (0.5), r0.z
 166  mul r0.z, r0.z, (1)
 167  mul r0.yz, r1.xxxx, r0.yyzy
 168  mad r1.xzw, r4.xxyz, r0.yyyy, r5.xxyz
 169  mul r0.yzw, r4.xxyz, r0.zzzz
 170  add r0.x, -r0.x, (1)
 171  mul r2.w, r0.x, r0.x
 172  mul r2.w, r2.w, r2.w
 173  mul r0.x, r0.x, r2.w
 174  mad r0.x, r0.x, (0.96), (0.04)
 175  mul r0.xyz, r0.xxxx, r0.yzwy
 176  mad r0.xyz, r2.xyzx, r1.xzwx, r0.xyzx
 177  mul r1.xzw, r7.xxyz, (0.5, 0, 0.5, 0.5)
 178  mad r0.w, r1.y, (2.23517e-08), (0.04)
 179  mad o0.xyz, r1.xzwx, r0.wwww, r0.xyzx
 180  mov o0.w, (1)
 181  ret
# instructions=182 raw_fallback=0 declared_len=1264
