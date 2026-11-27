# Grass.p0.43.dxbc  program_type=0 sm4.0 dwords=420
   0  dclconstantbuffer cb0[8].xyzw
   1  dclconstantbuffer cb1[42].xyzw
   2  dclconstantbuffer cb2[7].xyzw
   3  dclsampler s0
   4  dclsampler s1
   5  dclresource t0  ; extra=21845
   6  dclresource sat t1  ; extra=21845
   7  dclinputps v1.xy
   8  dclinputps v2.xyz
   9  dclinputps v3.xyz
  10  dclinputps v5.xyz
  11  dcloutput o0.xyzw
  12  dcloutput o1.xyzw
  13  dcloutput o2.xyzw
  14  dcloutput o3.xyzw
  15  dcltemps   ; extra=5
  16  mad r0.xy, v1.xyxx, cb0[5].xyxx, cb0[5].zwzz
  17  sample r0.xyzw, r0.xyxx, t0.xyzw, s1
  18  mul r0.xyz, r0.xyzx, cb0[6].xyzx
  19  add r0.w, r0.w, -cb0[7].x
  20  lt r0.w, r0.w, (0)
  21  discard r0.w
  22  eq r0.w, cb2[0].x, (1)
  23  if r0.w
  24  eq r0.w, cb2[0].y, (1)
  25  mul r1.xyz, v3.yyyy, cb2[2].xyzx
  26  mad r1.xyz, cb2[1].xyzx, v3.xxxx, r1.xyzx
  27  mad r1.xyz, cb2[3].xyzx, v3.zzzz, r1.xyzx
  28  add r1.xyz, r1.xyzx, cb2[4].xyzx
  29  movc r1.xyz, r0.wwww, r1.xyzx, v3.xyzx
  30  add r1.xyz, r1.xyzx, -cb2[6].xyzx
  31  mul r1.yzw, r1.xxyz, cb2[5].xxyz
  32  mul r0.w, r1.y, (0.25)
  33  mul r1.y, cb2[0].z, (0.5)
  34  mad r2.x, -cb2[0].z, (0.5), (0.25)
  35  max r0.w, r0.w, r1.y
  36  min r1.x, r2.x, r0.w
  37  sample r2.xyzw, r1.xzwx, t1.xyzw, s0
  38  add r3.xyz, r1.xzwx, (0.25, 0, 0, 0)
  39  sample r3.xyzw, r3.xyzx, t1.xyzw, s0
  40  add r1.xyz, r1.xzwx, (0.5, 0, 0, 0)
  41  sample r1.xyzw, r1.xyzx, t1.xyzw, s0
  42  mov r4.xyz, v2.xyzx
  43  mov r4.w, (1)
  44  dp4 r2.x, r2.xyzw, r4.xyzw
  45  dp4 r2.y, r3.xyzw, r4.xyzw
  46  dp4 r2.z, r1.xyzw, r4.xyzw
  47  else
  48  mov r1.xyz, v2.xyzx
  49  mov r1.w, (1)
  50  dp4 r2.x, cb1[39].xyzw, r1.xyzw
  51  dp4 r2.y, cb1[40].xyzw, r1.xyzw
  52  dp4 r2.z, cb1[41].xyzw, r1.xyzw
  53  endif
  54  add r1.xyz, r2.xyzx, v5.xyzx
  55  max r1.xyz, r1.xyzx, (0, 0, 0, 0)
  56  mul r0.xyz, r0.xyzx, (0.96, 0.96, 0.96, 0)
  57  mul r1.xyz, r1.xyzx, r0.xyzx
  58  exp o3.xyz, -r1.xyzx
  59  mov o0.xyz, r0.xyzx
  60  mov o0.w, (1)
  61  mov o1.xyzw, (0.04, 0.04, 0.04, 0)
  62  mad o2.xyz, v2.xyzx, (0.5, 0.5, 0.5, 0), (0.5, 0.5, 0.5, 0)
  63  mov o2.w, (1)
  64  mov o3.w, (1)
  65  ret
# instructions=66 raw_fallback=0 declared_len=420
