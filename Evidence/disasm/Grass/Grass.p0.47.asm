# Grass.p0.47.dxbc  program_type=0 sm4.0 dwords=448
   0  dclconstantbuffer cb0[8].xyzw
   1  dclconstantbuffer cb1[7].xyzw
   2  dclconstantbuffer cb2[1].xyzw
   3  dclconstantbuffer cb3[14].xyzw
   4  dclsampler s0
   5  dclsampler s1
   6  dclresource t0  ; extra=21845
   7  dclresource sat t1  ; extra=21845
   8  dclinputps v1.xy
   9  dclinputps v2.xyz
  10  dclinputps v3.xyz
  11  dclinputps v5.xyz
  12  dclinputps v6.x
  13  dcloutput o0.xyzw
  14  dcloutput o1.xyzw
  15  dcloutput o2.xyzw
  16  dcloutput o3.xyzw
  17  dcltemps   ; extra=5
  18  mad r0.xy, v1.xyxx, cb0[5].xyxx, cb0[5].zwzz
  19  sample r0.xyzw, r0.xyxx, t0.xyzw, s1
  20  mul r0.xyz, r0.xyzx, cb0[6].xyzx
  21  add r0.w, r0.w, -cb0[7].x
  22  lt r0.w, r0.w, (0)
  23  discard r0.w
  24  eq r0.w, cb1[0].x, (1)
  25  if r0.w
  26  eq r0.w, cb1[0].y, (1)
  27  mul r1.xyz, v3.yyyy, cb1[2].xyzx
  28  mad r1.xyz, cb1[1].xyzx, v3.xxxx, r1.xyzx
  29  mad r1.xyz, cb1[3].xyzx, v3.zzzz, r1.xyzx
  30  add r1.xyz, r1.xyzx, cb1[4].xyzx
  31  movc r1.xyz, r0.wwww, r1.xyzx, v3.xyzx
  32  add r1.xyz, r1.xyzx, -cb1[6].xyzx
  33  mul r1.yzw, r1.xxyz, cb1[5].xxyz
  34  mul r0.w, r1.y, (0.25)
  35  mul r1.y, cb1[0].z, (0.5)
  36  mad r2.x, -cb1[0].z, (0.5), (0.25)
  37  max r0.w, r0.w, r1.y
  38  min r1.x, r2.x, r0.w
  39  sample r2.xyzw, r1.xzwx, t1.xyzw, s0
  40  add r3.xyz, r1.xzwx, (0.25, 0, 0, 0)
  41  sample r3.xyzw, r3.xyzx, t1.xyzw, s0
  42  add r1.xyz, r1.xzwx, (0.5, 0, 0, 0)
  43  sample r1.xyzw, r1.xyzx, t1.xyzw, s0
  44  mov r4.xyz, v2.xyzx
  45  mov r4.w, (1)
  46  dp4 r2.x, r2.xyzw, r4.xyzw
  47  dp4 r2.y, r3.xyzw, r4.xyzw
  48  dp4 r2.z, r1.xyzw, r4.xyzw
  49  else
  50  iadd r0.w, v6.x, cb2[0].x
  51  imul null, r0.w, r0.w  ; extra=16385,7
  52  mov r1.xyz, v2.xyzx
  53  mov r1.w, (1)
  54  dp4 r2.x, cb3[r0.w].xyzw, r1.xyzw
  55  dp4 r2.y, cb3[r0.w+1].xyzw, r1.xyzw
  56  dp4 r2.z, cb3[r0.w+2].xyzw, r1.xyzw
  57  endif
  58  add r1.xyz, r2.xyzx, v5.xyzx
  59  max r1.xyz, r1.xyzx, (0, 0, 0, 0)
  60  mul r0.xyz, r0.xyzx, (0.96, 0.96, 0.96, 0)
  61  mul r1.xyz, r1.xyzx, r0.xyzx
  62  exp o3.xyz, -r1.xyzx
  63  mov o0.xyz, r0.xyzx
  64  mov o0.w, (1)
  65  mov o1.xyzw, (0.04, 0.04, 0.04, 0)
  66  mad o2.xyz, v2.xyzx, (0.5, 0.5, 0.5, 0), (0.5, 0.5, 0.5, 0)
  67  mov o2.w, (1)
  68  mov o3.w, (1)
  69  ret
# instructions=70 raw_fallback=0 declared_len=448
