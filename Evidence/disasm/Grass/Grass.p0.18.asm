# Grass.p0.18.dxbc  program_type=0 sm4.0 dwords=1390
   0  dclconstantbuffer cb0[8].xyzw
   1  dclconstantbuffer cb1[5].xyzw
   2  dclconstantbuffer cb2[47].xyzw
   3  dclconstantbuffer cb3[26].xyzw
   4  dclconstantbuffer cb4[12].xyzw
   5  dclconstantbuffer cb5[8].xyzw
   6  dclconstantbuffer cb6[7].xyzw
   7  dclsampler s0
   8  dclsampler s1
   9  dclsampler s2
  10  dclsampler s3
  11  dclresource t0  ; extra=21845
  12  dclresource t1  ; extra=21845
  13  dclresource sat t2  ; extra=21845
  14  dclresource sat t3  ; extra=21845
  15  dclresource sat t4  ; extra=21845
  16  dclinputps v1.xy
  17  dclinputps v2.xyz
  18  dclinputps v3.xyz
  19  dclinputps v4.xyz
  20  dclinputps v5.xyw
  21  dcloutput o0.xyzw
  22  dcltemps   ; extra=12
  23  add r0.xyz, -v3.xyzx, cb1[4].xyzx
  24  dp3 r0.w, r0.xyzx, r0.xyzx
  25  rsq r0.w, r0.w
  26  mul r1.xyz, r0.wwww, r0.xyzx
  27  mad r2.xy, v1.xyxx, cb0[5].xyxx, cb0[5].zwzz
  28  sample r2.xyzw, r2.xyxx, t0.xyzw, s3
  29  mul r2.xyz, r2.xyzx, cb0[6].xyzx
  30  add r1.w, r2.w, -cb0[7].x
  31  lt r1.w, r1.w, (0)
  32  discard r1.w
  33  mov r3.x, cb4[9].z
  34  mov r3.y, cb4[10].z
  35  mov r3.z, cb4[11].z
  36  dp3 r1.w, r0.xyzx, r3.xyzx
  37  add r3.xyz, v3.xyzx, -cb3[25].xyzx
  38  dp3 r2.w, r3.xyzx, r3.xyzx
  39  sqrt r2.w, r2.w
  40  add r2.w, -r1.w, r2.w
  41  mad r1.w, cb3[25].w, r2.w, r1.w
  42  mad sat r1.w, r1.w, cb3[24].z, cb3[24].w
  43  eq r2.w, cb6[0].x, (1)
  44  if r2.w
  45  eq r3.x, cb6[0].y, (1)
  46  mul r3.yzw, v3.yyyy, cb6[2].xxyz
  47  mad r3.yzw, cb6[1].xxyz, v3.xxxx, r3.yyzw
  48  mad r3.yzw, cb6[3].xxyz, v3.zzzz, r3.yyzw
  49  add r3.yzw, r3.yyzw, cb6[4].xxyz
  50  movc r3.xyz, r3.xxxx, r3.yzwy, v3.xyzx
  51  add r3.xyz, r3.xyzx, -cb6[6].xyzx
  52  mul r3.yzw, r3.xxyz, cb6[5].xxyz
  53  mad r3.y, r3.y, (0.25), (0.75)
  54  mad r4.x, cb6[0].z, (0.5), (0.75)
  55  max r3.x, r3.y, r4.x
  56  sample r3.xyzw, r3.xzwx, t4.xyzw, s1
  57  else
  58  mov r3.xyzw, (1, 1, 1, 1)
  59  endif
  60  dp4 sat r3.x, r3.xyzw, cb2[46].xyzw
  61  div r3.yz, v5.xxyx, v5.wwww
  62  sample r4.xyzw, r3.yzyy, t1.xyzw, s2
  63  add r3.x, r3.x, -r4.x
  64  mad r1.w, r1.w, r3.x, r4.x
  65  dp3 r3.x, -r1.xyzx, v2.xyzx
  66  add r3.x, r3.x, r3.x
  67  mad r3.xyz, v2.xyzx, -r3.xxxx, -r1.xyzx
  68  mul r4.xyz, r1.wwww, cb0[2].xyzx
  69  if r2.w
  70  eq r1.w, cb6[0].y, (1)
  71  mul r5.xyz, v3.yyyy, cb6[2].xyzx
  72  mad r5.xyz, cb6[1].xyzx, v3.xxxx, r5.xyzx
  73  mad r5.xyz, cb6[3].xyzx, v3.zzzz, r5.xyzx
  74  add r5.xyz, r5.xyzx, cb6[4].xyzx
  75  movc r5.xyz, r1.wwww, r5.xyzx, v3.xyzx
  76  add r5.xyz, r5.xyzx, -cb6[6].xyzx
  77  mul r5.yzw, r5.xxyz, cb6[5].xxyz
  78  mul r1.w, r5.y, (0.25)
  79  mul r2.w, cb6[0].z, (0.5)
  80  mad r3.w, -cb6[0].z, (0.5), (0.25)
  81  max r1.w, r1.w, r2.w
  82  min r5.x, r3.w, r1.w
  83  sample r6.xyzw, r5.xzwx, t4.xyzw, s1
  84  add r7.xyz, r5.xzwx, (0.25, 0, 0, 0)
  85  sample r7.xyzw, r7.xyzx, t4.xyzw, s1
  86  add r5.xyz, r5.xzwx, (0.5, 0, 0, 0)
  87  sample r5.xyzw, r5.xyzx, t4.xyzw, s1
  88  mov r8.xyz, v2.xyzx
  89  mov r8.w, (1)
  90  dp4 r6.x, r6.xyzw, r8.xyzw
  91  dp4 r6.y, r7.xyzw, r8.xyzw
  92  dp4 r6.z, r5.xyzw, r8.xyzw
  93  else
  94  mov r5.xyz, v2.xyzx
  95  mov r5.w, (1)
  96  dp4 r6.x, cb2[39].xyzw, r5.xyzw
  97  dp4 r6.y, cb2[40].xyzw, r5.xyzw
  98  dp4 r6.z, cb2[41].xyzw, r5.xyzw
  99  endif
 100  add r5.xyz, r6.xyzx, v4.xyzx
 101  max r5.xyz, r5.xyzx, (0, 0, 0, 0)
 102  lt r1.w, (0), cb5[2].w
 103  if r1.w
 104  dp3 r1.w, r3.xyzx, r3.xyzx
 105  rsq r1.w, r1.w
 106  mul r6.xyz, r1.wwww, r3.xyzx
 107  add r7.xyz, -v3.xyzx, cb5[0].xyzx
 108  div r7.xyz, r7.xyzx, r6.xyzx
 109  add r8.xyz, -v3.xyzx, cb5[1].xyzx
 110  div r8.xyz, r8.xyzx, r6.xyzx
 111  lt r9.xyz, (0, 0, 0, 0), r6.xyzx
 112  movc r7.xyz, r9.xyzx, r7.xyzx, r8.xyzx
 113  min r1.w, r7.y, r7.x
 114  min r1.w, r7.z, r1.w
 115  add r7.xyz, v3.xyzx, -cb5[2].xyzx
 116  mad r6.xyz, r6.xyzx, r1.wwww, r7.xyzx
 117  else
 118  mov r6.xyz, r3.xyzx
 119  endif
 120  samplel r6.xyzw, r6.xyzx, t2.xyzw, s0  ; extra=16385,1086324736
 121  add r1.w, r6.w, (-1)
 122  mad r1.w, cb5[3].w, r1.w, (1)
 123  log r1.w, r1.w
 124  mul r1.w, r1.w, cb5[3].y
 125  exp r1.w, r1.w
 126  mul r1.w, r1.w, cb5[3].x
 127  mul r7.xyz, r6.xyzx, r1.wwww
 128  lt r2.w, cb5[1].w, (0.99999)
 129  if r2.w
 130  lt r2.w, (0), cb5[6].w
 131  if r2.w
 132  dp3 r2.w, r3.xyzx, r3.xyzx
 133  rsq r2.w, r2.w
 134  mul r8.xyz, r2.wwww, r3.xyzx
 135  add r9.xyz, -v3.xyzx, cb5[4].xyzx
 136  div r9.xyz, r9.xyzx, r8.xyzx
 137  add r10.xyz, -v3.xyzx, cb5[5].xyzx
 138  div r10.xyz, r10.xyzx, r8.xyzx
 139  lt r11.xyz, (0, 0, 0, 0), r8.xyzx
 140  movc r9.xyz, r11.xyzx, r9.xyzx, r10.xyzx
 141  min r2.w, r9.y, r9.x
 142  min r2.w, r9.z, r2.w
 143  add r9.xyz, v3.xyzx, -cb5[6].xyzx
 144  mad r3.xyz, r8.xyzx, r2.wwww, r9.xyzx
 145  endif
 146  samplel r3.xyzw, r3.xyzx, t3.xyzw, s0  ; extra=16385,1086324736
 147  add r2.w, r3.w, (-1)
 148  mad r2.w, cb5[7].w, r2.w, (1)
 149  log r2.w, r2.w
 150  mul r2.w, r2.w, cb5[7].y
 151  exp r2.w, r2.w
 152  mul r2.w, r2.w, cb5[7].x
 153  mul r3.xyz, r3.xyzx, r2.wwww
 154  mad r6.xyz, r1.wwww, r6.xyzx, -r3.xyzx
 155  mad r7.xyz, cb5[1].wwww, r6.xyzx, r3.xyzx
 156  endif
 157  dp3 r1.w, v2.xyzx, v2.xyzx
 158  rsq r1.w, r1.w
 159  mul r3.xyz, r1.wwww, v2.xyzx
 160  mul r2.xyz, r2.xyzx, (0.96, 0.96, 0.96, 0)
 161  mad r0.xyz, r0.xyzx, r0.wwww, cb2[0].xyzx
 162  dp3 r0.w, r0.xyzx, r0.xyzx
 163  max r0.w, r0.w, (0.001)
 164  rsq r0.w, r0.w
 165  mul r0.xyz, r0.wwww, r0.xyzx
 166  dp3 r0.w, r3.xyzx, r1.xyzx
 167  dp3 sat r1.x, r3.xyzx, cb2[0].xyzx
 168  dp3 sat r0.x, cb2[0].xyzx, r0.xyzx
 169  dp2 r0.y, r0.xxxx, r0.xxxx
 170  add r0.y, r0.y, (-0.5)
 171  add r0.z, -r1.x, (1)
 172  mul r1.y, r0.z, r0.z
 173  mul r1.y, r1.y, r1.y
 174  mul r0.z, r0.z, r1.y
 175  mad r0.z, r0.y, r0.z, (1)
 176  add r1.y, -absr0.w, (1)
 177  mul r1.z, r1.y, r1.y
 178  mul r1.z, r1.z, r1.z
 179  mul r1.y, r1.y, r1.z
 180  mad r0.y, r0.y, r1.y, (1)
 181  mul r0.y, r0.y, r0.z
 182  add r0.z, absr0.w, r1.x
 183  add r0.z, r0.z, (1e-05)
 184  div r0.z, (0.5), r0.z
 185  mul r0.z, r0.z, (1)
 186  mul r0.yz, r1.xxxx, r0.yyzy
 187  mad r1.xzw, r4.xxyz, r0.yyyy, r5.xxyz
 188  mul r0.yzw, r4.xxyz, r0.zzzz
 189  add r0.x, -r0.x, (1)
 190  mul r2.w, r0.x, r0.x
 191  mul r2.w, r2.w, r2.w
 192  mul r0.x, r0.x, r2.w
 193  mad r0.x, r0.x, (0.96), (0.04)
 194  mul r0.xyz, r0.xxxx, r0.yzwy
 195  mad r0.xyz, r2.xyzx, r1.xzwx, r0.xyzx
 196  mul r1.xzw, r7.xxyz, (0.5, 0, 0.5, 0.5)
 197  mad r0.w, r1.y, (2.23517e-08), (0.04)
 198  mad o0.xyz, r1.xzwx, r0.wwww, r0.xyzx
 199  mov o0.w, (1)
 200  ret
# instructions=201 raw_fallback=0 declared_len=1390
