# Grass.p0.21.dxbc  program_type=0 sm4.0 dwords=1296
   0  dclconstantbuffer cb0[8].xyzw
   1  dclconstantbuffer cb1[5].xyzw
   2  dclconstantbuffer cb2[47].xyzw
   3  dclconstantbuffer cb3[8].xyzw
   4  dclconstantbuffer cb4[7].xyzw
   5  dclconstantbuffer cb5[1].xyzw
   6  dclconstantbuffer cb6[14].xyzw
   7  dclsampler s0
   8  dclsampler s1
   9  dclsampler s2
  10  dclresource t0  ; extra=21845
  11  dclresource sat t1  ; extra=21845
  12  dclresource sat t2  ; extra=21845
  13  dclresource sat t3  ; extra=21845
  14  dclinputps v1.xy
  15  dclinputps v2.xyz
  16  dclinputps v3.xyz
  17  dclinputps v4.xyz
  18  dclinputps v6.x
  19  dcloutput o0.xyzw
  20  dcltemps   ; extra=12
  21  iadd r0.x, v6.x, cb5[0].x
  22  add r0.yzw, -v3.xxyz, cb1[4].xxyz
  23  dp3 r1.x, r0.yzwy, r0.yzwy
  24  rsq r1.x, r1.x
  25  mul r1.yzw, r0.yyzw, r1.xxxx
  26  mad r2.xy, v1.xyxx, cb0[5].xyxx, cb0[5].zwzz
  27  sample r2.xyzw, r2.xyxx, t0.xyzw, s2
  28  mul r2.xyz, r2.xyzx, cb0[6].xyzx
  29  add r2.w, r2.w, -cb0[7].x
  30  lt r2.w, r2.w, (0)
  31  discard r2.w
  32  imul null, r0.x, r0.x  ; extra=16385,7
  33  eq r2.w, cb4[0].x, (1)
  34  if r2.w
  35  eq r3.x, cb4[0].y, (1)
  36  mul r3.yzw, v3.yyyy, cb4[2].xxyz
  37  mad r3.yzw, cb4[1].xxyz, v3.xxxx, r3.yyzw
  38  mad r3.yzw, cb4[3].xxyz, v3.zzzz, r3.yyzw
  39  add r3.yzw, r3.yyzw, cb4[4].xxyz
  40  movc r3.xyz, r3.xxxx, r3.yzwy, v3.xyzx
  41  add r3.xyz, r3.xyzx, -cb4[6].xyzx
  42  mul r3.yzw, r3.xxyz, cb4[5].xxyz
  43  mad r3.y, r3.y, (0.25), (0.75)
  44  mad r4.x, cb4[0].z, (0.5), (0.75)
  45  max r3.x, r3.y, r4.x
  46  sample r3.xyzw, r3.xzwx, t3.xyzw, s1
  47  else
  48  mov r3.xyzw, cb6[r0.x+6].wwww
  49  endif
  50  dp4 sat r3.x, r3.xyzw, cb2[46].xyzw
  51  dp3 r3.y, -r1.yzwy, v2.xyzx
  52  add r3.y, r3.y, r3.y
  53  mad r3.yzw, v2.xxyz, -r3.yyyy, -r1.yyzw
  54  mul r4.xyz, r3.xxxx, cb0[2].xyzx
  55  if r2.w
  56  eq r2.w, cb4[0].y, (1)
  57  mul r5.xyz, v3.yyyy, cb4[2].xyzx
  58  mad r5.xyz, cb4[1].xyzx, v3.xxxx, r5.xyzx
  59  mad r5.xyz, cb4[3].xyzx, v3.zzzz, r5.xyzx
  60  add r5.xyz, r5.xyzx, cb4[4].xyzx
  61  movc r5.xyz, r2.wwww, r5.xyzx, v3.xyzx
  62  add r5.xyz, r5.xyzx, -cb4[6].xyzx
  63  mul r5.yzw, r5.xxyz, cb4[5].xxyz
  64  mul r2.w, r5.y, (0.25)
  65  mul r3.x, cb4[0].z, (0.5)
  66  mad r4.w, -cb4[0].z, (0.5), (0.25)
  67  max r2.w, r2.w, r3.x
  68  min r5.x, r4.w, r2.w
  69  sample r6.xyzw, r5.xzwx, t3.xyzw, s1
  70  add r7.xyz, r5.xzwx, (0.25, 0, 0, 0)
  71  sample r7.xyzw, r7.xyzx, t3.xyzw, s1
  72  add r5.xyz, r5.xzwx, (0.5, 0, 0, 0)
  73  sample r5.xyzw, r5.xyzx, t3.xyzw, s1
  74  mov r8.xyz, v2.xyzx
  75  mov r8.w, (1)
  76  dp4 r6.x, r6.xyzw, r8.xyzw
  77  dp4 r6.y, r7.xyzw, r8.xyzw
  78  dp4 r6.z, r5.xyzw, r8.xyzw
  79  else
  80  mov r5.xyz, v2.xyzx
  81  mov r5.w, (1)
  82  dp4 r6.x, cb6[r0.x].xyzw, r5.xyzw
  83  dp4 r6.y, cb6[r0.x+1].xyzw, r5.xyzw
  84  dp4 r6.z, cb6[r0.x+2].xyzw, r5.xyzw
  85  endif
  86  add r5.xyz, r6.xyzx, v4.xyzx
  87  max r5.xyz, r5.xyzx, (0, 0, 0, 0)
  88  lt r0.x, (0), cb3[2].w
  89  if r0.x
  90  dp3 r0.x, r3.yzwy, r3.yzwy
  91  rsq r0.x, r0.x
  92  mul r6.xyz, r0.xxxx, r3.yzwy
  93  add r7.xyz, -v3.xyzx, cb3[0].xyzx
  94  div r7.xyz, r7.xyzx, r6.xyzx
  95  add r8.xyz, -v3.xyzx, cb3[1].xyzx
  96  div r8.xyz, r8.xyzx, r6.xyzx
  97  lt r9.xyz, (0, 0, 0, 0), r6.xyzx
  98  movc r7.xyz, r9.xyzx, r7.xyzx, r8.xyzx
  99  min r0.x, r7.y, r7.x
 100  min r0.x, r7.z, r0.x
 101  add r7.xyz, v3.xyzx, -cb3[2].xyzx
 102  mad r6.xyz, r6.xyzx, r0.xxxx, r7.xyzx
 103  else
 104  mov r6.xyz, r3.yzwy
 105  endif
 106  samplel r6.xyzw, r6.xyzx, t1.xyzw, s0  ; extra=16385,1086324736
 107  add r0.x, r6.w, (-1)
 108  mad r0.x, cb3[3].w, r0.x, (1)
 109  log r0.x, r0.x
 110  mul r0.x, r0.x, cb3[3].y
 111  exp r0.x, r0.x
 112  mul r0.x, r0.x, cb3[3].x
 113  mul r7.xyz, r6.xyzx, r0.xxxx
 114  lt r2.w, cb3[1].w, (0.99999)
 115  if r2.w
 116  lt r2.w, (0), cb3[6].w
 117  if r2.w
 118  dp3 r2.w, r3.yzwy, r3.yzwy
 119  rsq r2.w, r2.w
 120  mul r8.xyz, r2.wwww, r3.yzwy
 121  add r9.xyz, -v3.xyzx, cb3[4].xyzx
 122  div r9.xyz, r9.xyzx, r8.xyzx
 123  add r10.xyz, -v3.xyzx, cb3[5].xyzx
 124  div r10.xyz, r10.xyzx, r8.xyzx
 125  lt r11.xyz, (0, 0, 0, 0), r8.xyzx
 126  movc r9.xyz, r11.xyzx, r9.xyzx, r10.xyzx
 127  min r2.w, r9.y, r9.x
 128  min r2.w, r9.z, r2.w
 129  add r9.xyz, v3.xyzx, -cb3[6].xyzx
 130  mad r3.yzw, r8.xxyz, r2.wwww, r9.xxyz
 131  endif
 132  samplel r3.xyzw, r3.yzwy, t2.xyzw, s0  ; extra=16385,1086324736
 133  add r2.w, r3.w, (-1)
 134  mad r2.w, cb3[7].w, r2.w, (1)
 135  log r2.w, r2.w
 136  mul r2.w, r2.w, cb3[7].y
 137  exp r2.w, r2.w
 138  mul r2.w, r2.w, cb3[7].x
 139  mul r3.xyz, r3.xyzx, r2.wwww
 140  mad r6.xyz, r0.xxxx, r6.xyzx, -r3.xyzx
 141  mad r7.xyz, cb3[1].wwww, r6.xyzx, r3.xyzx
 142  endif
 143  dp3 r0.x, v2.xyzx, v2.xyzx
 144  rsq r0.x, r0.x
 145  mul r3.xyz, r0.xxxx, v2.xyzx
 146  mul r2.xyz, r2.xyzx, (0.96, 0.96, 0.96, 0)
 147  mad r0.xyz, r0.yzwy, r1.xxxx, cb2[0].xyzx
 148  dp3 r0.w, r0.xyzx, r0.xyzx
 149  max r0.w, r0.w, (0.001)
 150  rsq r0.w, r0.w
 151  mul r0.xyz, r0.wwww, r0.xyzx
 152  dp3 r0.w, r3.xyzx, r1.yzwy
 153  dp3 sat r1.x, r3.xyzx, cb2[0].xyzx
 154  dp3 sat r0.x, cb2[0].xyzx, r0.xyzx
 155  dp2 r0.y, r0.xxxx, r0.xxxx
 156  add r0.y, r0.y, (-0.5)
 157  add r0.z, -r1.x, (1)
 158  mul r1.y, r0.z, r0.z
 159  mul r1.y, r1.y, r1.y
 160  mul r0.z, r0.z, r1.y
 161  mad r0.z, r0.y, r0.z, (1)
 162  add r1.y, -absr0.w, (1)
 163  mul r1.z, r1.y, r1.y
 164  mul r1.z, r1.z, r1.z
 165  mul r1.y, r1.y, r1.z
 166  mad r0.y, r0.y, r1.y, (1)
 167  mul r0.y, r0.y, r0.z
 168  add r0.z, absr0.w, r1.x
 169  add r0.z, r0.z, (1e-05)
 170  div r0.z, (0.5), r0.z
 171  mul r0.z, r0.z, (1)
 172  mul r0.yz, r1.xxxx, r0.yyzy
 173  mad r1.xzw, r4.xxyz, r0.yyyy, r5.xxyz
 174  mul r0.yzw, r4.xxyz, r0.zzzz
 175  add r0.x, -r0.x, (1)
 176  mul r2.w, r0.x, r0.x
 177  mul r2.w, r2.w, r2.w
 178  mul r0.x, r0.x, r2.w
 179  mad r0.x, r0.x, (0.96), (0.04)
 180  mul r0.xyz, r0.xxxx, r0.yzwy
 181  mad r0.xyz, r2.xyzx, r1.xzwx, r0.xyzx
 182  mul r1.xzw, r7.xxyz, (0.5, 0, 0.5, 0.5)
 183  mad r0.w, r1.y, (2.23517e-08), (0.04)
 184  mad o0.xyz, r1.xzwx, r0.wwww, r0.xyzx
 185  mov o0.w, (1)
 186  ret
# instructions=187 raw_fallback=0 declared_len=1296
