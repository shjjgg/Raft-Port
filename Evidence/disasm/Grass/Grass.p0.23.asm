# Grass.p0.23.dxbc  program_type=0 sm4.0 dwords=1422
   0  dclconstantbuffer cb0[8].xyzw
   1  dclconstantbuffer cb1[5].xyzw
   2  dclconstantbuffer cb2[47].xyzw
   3  dclconstantbuffer cb3[26].xyzw
   4  dclconstantbuffer cb4[12].xyzw
   5  dclconstantbuffer cb5[8].xyzw
   6  dclconstantbuffer cb6[7].xyzw
   7  dclconstantbuffer cb7[1].xyzw
   8  dclconstantbuffer cb8[14].xyzw
   9  dclsampler s0
  10  dclsampler s1
  11  dclsampler s2
  12  dclsampler s3
  13  dclresource t0  ; extra=21845
  14  dclresource t1  ; extra=21845
  15  dclresource sat t2  ; extra=21845
  16  dclresource sat t3  ; extra=21845
  17  dclresource sat t4  ; extra=21845
  18  dclinputps v1.xy
  19  dclinputps v2.xyz
  20  dclinputps v3.xyz
  21  dclinputps v4.xyz
  22  dclinputps v5.xyw
  23  dclinputps v6.x
  24  dcloutput o0.xyzw
  25  dcltemps   ; extra=12
  26  iadd r0.x, v6.x, cb7[0].x
  27  add r0.yzw, -v3.xxyz, cb1[4].xxyz
  28  dp3 r1.x, r0.yzwy, r0.yzwy
  29  rsq r1.x, r1.x
  30  mul r1.yzw, r0.yyzw, r1.xxxx
  31  mad r2.xy, v1.xyxx, cb0[5].xyxx, cb0[5].zwzz
  32  sample r2.xyzw, r2.xyxx, t0.xyzw, s3
  33  mul r2.xyz, r2.xyzx, cb0[6].xyzx
  34  add r2.w, r2.w, -cb0[7].x
  35  lt r2.w, r2.w, (0)
  36  discard r2.w
  37  mov r3.x, cb4[9].z
  38  mov r3.y, cb4[10].z
  39  mov r3.z, cb4[11].z
  40  dp3 r2.w, r0.yzwy, r3.xyzx
  41  add r3.xyz, v3.xyzx, -cb3[25].xyzx
  42  dp3 r3.x, r3.xyzx, r3.xyzx
  43  sqrt r3.x, r3.x
  44  add r3.x, -r2.w, r3.x
  45  mad r2.w, cb3[25].w, r3.x, r2.w
  46  mad sat r2.w, r2.w, cb3[24].z, cb3[24].w
  47  imul null, r0.x, r0.x  ; extra=16385,7
  48  eq r3.x, cb6[0].x, (1)
  49  if r3.x
  50  eq r3.y, cb6[0].y, (1)
  51  mul r4.xyz, v3.yyyy, cb6[2].xyzx
  52  mad r4.xyz, cb6[1].xyzx, v3.xxxx, r4.xyzx
  53  mad r4.xyz, cb6[3].xyzx, v3.zzzz, r4.xyzx
  54  add r4.xyz, r4.xyzx, cb6[4].xyzx
  55  movc r3.yzw, r3.yyyy, r4.xxyz, v3.xxyz
  56  add r3.yzw, r3.yyzw, -cb6[6].xxyz
  57  mul r4.yzw, r3.yyzw, cb6[5].xxyz
  58  mad r3.y, r4.y, (0.25), (0.75)
  59  mad r3.z, cb6[0].z, (0.5), (0.75)
  60  max r4.x, r3.z, r3.y
  61  sample r4.xyzw, r4.xzwx, t4.xyzw, s1
  62  else
  63  mov r4.xyzw, cb8[r0.x+6].wwww
  64  endif
  65  dp4 sat r3.y, r4.xyzw, cb2[46].xyzw
  66  div r3.zw, v5.xxxy, v5.wwww
  67  sample r4.xyzw, r3.zwzz, t1.xyzw, s2
  68  add r3.y, r3.y, -r4.x
  69  mad r2.w, r2.w, r3.y, r4.x
  70  dp3 r3.y, -r1.yzwy, v2.xyzx
  71  add r3.y, r3.y, r3.y
  72  mad r3.yzw, v2.xxyz, -r3.yyyy, -r1.yyzw
  73  mul r4.xyz, r2.wwww, cb0[2].xyzx
  74  if r3.x
  75  eq r2.w, cb6[0].y, (1)
  76  mul r5.xyz, v3.yyyy, cb6[2].xyzx
  77  mad r5.xyz, cb6[1].xyzx, v3.xxxx, r5.xyzx
  78  mad r5.xyz, cb6[3].xyzx, v3.zzzz, r5.xyzx
  79  add r5.xyz, r5.xyzx, cb6[4].xyzx
  80  movc r5.xyz, r2.wwww, r5.xyzx, v3.xyzx
  81  add r5.xyz, r5.xyzx, -cb6[6].xyzx
  82  mul r5.yzw, r5.xxyz, cb6[5].xxyz
  83  mul r2.w, r5.y, (0.25)
  84  mul r3.x, cb6[0].z, (0.5)
  85  mad r4.w, -cb6[0].z, (0.5), (0.25)
  86  max r2.w, r2.w, r3.x
  87  min r5.x, r4.w, r2.w
  88  sample r6.xyzw, r5.xzwx, t4.xyzw, s1
  89  add r7.xyz, r5.xzwx, (0.25, 0, 0, 0)
  90  sample r7.xyzw, r7.xyzx, t4.xyzw, s1
  91  add r5.xyz, r5.xzwx, (0.5, 0, 0, 0)
  92  sample r5.xyzw, r5.xyzx, t4.xyzw, s1
  93  mov r8.xyz, v2.xyzx
  94  mov r8.w, (1)
  95  dp4 r6.x, r6.xyzw, r8.xyzw
  96  dp4 r6.y, r7.xyzw, r8.xyzw
  97  dp4 r6.z, r5.xyzw, r8.xyzw
  98  else
  99  mov r5.xyz, v2.xyzx
 100  mov r5.w, (1)
 101  dp4 r6.x, cb8[r0.x].xyzw, r5.xyzw
 102  dp4 r6.y, cb8[r0.x+1].xyzw, r5.xyzw
 103  dp4 r6.z, cb8[r0.x+2].xyzw, r5.xyzw
 104  endif
 105  add r5.xyz, r6.xyzx, v4.xyzx
 106  max r5.xyz, r5.xyzx, (0, 0, 0, 0)
 107  lt r0.x, (0), cb5[2].w
 108  if r0.x
 109  dp3 r0.x, r3.yzwy, r3.yzwy
 110  rsq r0.x, r0.x
 111  mul r6.xyz, r0.xxxx, r3.yzwy
 112  add r7.xyz, -v3.xyzx, cb5[0].xyzx
 113  div r7.xyz, r7.xyzx, r6.xyzx
 114  add r8.xyz, -v3.xyzx, cb5[1].xyzx
 115  div r8.xyz, r8.xyzx, r6.xyzx
 116  lt r9.xyz, (0, 0, 0, 0), r6.xyzx
 117  movc r7.xyz, r9.xyzx, r7.xyzx, r8.xyzx
 118  min r0.x, r7.y, r7.x
 119  min r0.x, r7.z, r0.x
 120  add r7.xyz, v3.xyzx, -cb5[2].xyzx
 121  mad r6.xyz, r6.xyzx, r0.xxxx, r7.xyzx
 122  else
 123  mov r6.xyz, r3.yzwy
 124  endif
 125  samplel r6.xyzw, r6.xyzx, t2.xyzw, s0  ; extra=16385,1086324736
 126  add r0.x, r6.w, (-1)
 127  mad r0.x, cb5[3].w, r0.x, (1)
 128  log r0.x, r0.x
 129  mul r0.x, r0.x, cb5[3].y
 130  exp r0.x, r0.x
 131  mul r0.x, r0.x, cb5[3].x
 132  mul r7.xyz, r6.xyzx, r0.xxxx
 133  lt r2.w, cb5[1].w, (0.99999)
 134  if r2.w
 135  lt r2.w, (0), cb5[6].w
 136  if r2.w
 137  dp3 r2.w, r3.yzwy, r3.yzwy
 138  rsq r2.w, r2.w
 139  mul r8.xyz, r2.wwww, r3.yzwy
 140  add r9.xyz, -v3.xyzx, cb5[4].xyzx
 141  div r9.xyz, r9.xyzx, r8.xyzx
 142  add r10.xyz, -v3.xyzx, cb5[5].xyzx
 143  div r10.xyz, r10.xyzx, r8.xyzx
 144  lt r11.xyz, (0, 0, 0, 0), r8.xyzx
 145  movc r9.xyz, r11.xyzx, r9.xyzx, r10.xyzx
 146  min r2.w, r9.y, r9.x
 147  min r2.w, r9.z, r2.w
 148  add r9.xyz, v3.xyzx, -cb5[6].xyzx
 149  mad r3.yzw, r8.xxyz, r2.wwww, r9.xxyz
 150  endif
 151  samplel r3.xyzw, r3.yzwy, t3.xyzw, s0  ; extra=16385,1086324736
 152  add r2.w, r3.w, (-1)
 153  mad r2.w, cb5[7].w, r2.w, (1)
 154  log r2.w, r2.w
 155  mul r2.w, r2.w, cb5[7].y
 156  exp r2.w, r2.w
 157  mul r2.w, r2.w, cb5[7].x
 158  mul r3.xyz, r3.xyzx, r2.wwww
 159  mad r6.xyz, r0.xxxx, r6.xyzx, -r3.xyzx
 160  mad r7.xyz, cb5[1].wwww, r6.xyzx, r3.xyzx
 161  endif
 162  dp3 r0.x, v2.xyzx, v2.xyzx
 163  rsq r0.x, r0.x
 164  mul r3.xyz, r0.xxxx, v2.xyzx
 165  mul r2.xyz, r2.xyzx, (0.96, 0.96, 0.96, 0)
 166  mad r0.xyz, r0.yzwy, r1.xxxx, cb2[0].xyzx
 167  dp3 r0.w, r0.xyzx, r0.xyzx
 168  max r0.w, r0.w, (0.001)
 169  rsq r0.w, r0.w
 170  mul r0.xyz, r0.wwww, r0.xyzx
 171  dp3 r0.w, r3.xyzx, r1.yzwy
 172  dp3 sat r1.x, r3.xyzx, cb2[0].xyzx
 173  dp3 sat r0.x, cb2[0].xyzx, r0.xyzx
 174  dp2 r0.y, r0.xxxx, r0.xxxx
 175  add r0.y, r0.y, (-0.5)
 176  add r0.z, -r1.x, (1)
 177  mul r1.y, r0.z, r0.z
 178  mul r1.y, r1.y, r1.y
 179  mul r0.z, r0.z, r1.y
 180  mad r0.z, r0.y, r0.z, (1)
 181  add r1.y, -absr0.w, (1)
 182  mul r1.z, r1.y, r1.y
 183  mul r1.z, r1.z, r1.z
 184  mul r1.y, r1.y, r1.z
 185  mad r0.y, r0.y, r1.y, (1)
 186  mul r0.y, r0.y, r0.z
 187  add r0.z, absr0.w, r1.x
 188  add r0.z, r0.z, (1e-05)
 189  div r0.z, (0.5), r0.z
 190  mul r0.z, r0.z, (1)
 191  mul r0.yz, r1.xxxx, r0.yyzy
 192  mad r1.xzw, r4.xxyz, r0.yyyy, r5.xxyz
 193  mul r0.yzw, r4.xxyz, r0.zzzz
 194  add r0.x, -r0.x, (1)
 195  mul r2.w, r0.x, r0.x
 196  mul r2.w, r2.w, r2.w
 197  mul r0.x, r0.x, r2.w
 198  mad r0.x, r0.x, (0.96), (0.04)
 199  mul r0.xyz, r0.xxxx, r0.yzwy
 200  mad r0.xyz, r2.xyzx, r1.xzwx, r0.xyzx
 201  mul r1.xzw, r7.xxyz, (0.5, 0, 0.5, 0.5)
 202  mad r0.w, r1.y, (2.23517e-08), (0.04)
 203  mad o0.xyz, r1.xzwx, r0.wwww, r0.xyzx
 204  mov o0.w, (1)
 205  ret
# instructions=206 raw_fallback=0 declared_len=1422
