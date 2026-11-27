# Grass.p0.25.dxbc  program_type=1 sm4.0 dwords=328
   0  dclconstantbuffer cb0[9].xyzw
   1  dclconstantbuffer cb1[1].xyzw
   2  dclconstantbuffer cb2[7].xyzw
   3  dclconstantbuffer cb3[21].xyzw
   4  dclsampler s0
   5  dclresource t0  ; extra=21845
   6  dclinput v0.xyzw
   7  dclinput v2.xyz
   8  dclinput v3.xy
   9  dclinput v7.x
  10  dcloutputsiv o0.xyzw  ; extra=1
  11  dcloutput o1.xy
  12  dcloutput o2.xyz
  13  dcloutput o3.xyz
  14  dcloutput o4.xyzw
  15  dcltemps   ; extra=2
  16  mul r0.xy, v0.yyyy, cb2[1].xzxx
  17  mad r0.xy, cb2[0].xzxx, v0.xxxx, r0.xyxx
  18  mad r0.xy, cb2[2].xzxx, v0.zzzz, r0.xyxx
  19  mad r0.xy, cb2[3].xzxx, v0.wwww, r0.xyxx
  20  mul r0.zw, r0.xxxy, cb0[4].xxxx
  21  mul r1.x, cb0[4].y, cb1[0].y
  22  mad r0.zw, r1.xxxx, (0, 0, 1.2, 1.2), r0.zzzw
  23  mad r0.xy, r0.xyxx, cb0[4].xxxx, r1.xxxx
  24  samplel r1.xyzw, r0.xyxx, t0.xyzw, s0  ; extra=16385,0
  25  samplel r0.xyzw, r0.zwzz, t0.xyzw, s0  ; extra=16385,0
  26  mov r1.z, r0.x
  27  mov r1.y, (0)
  28  mul r0.xyz, r1.xyzx, v7.xxxx
  29  mad r0.xyz, r0.xyzx, cb0[4].zzzz, v0.xyzx
  30  mul r1.xyzw, r0.yyyy, cb2[1].xyzw
  31  mad r1.xyzw, cb2[0].xyzw, r0.xxxx, r1.xyzw
  32  mad r0.xyzw, cb2[2].xyzw, r0.zzzz, r1.xyzw
  33  add r1.xyzw, r0.xyzw, cb2[3].xyzw
  34  mad o3.xyz, cb2[3].xyzx, v0.wwww, r0.xyzx
  35  mul r0.xyzw, r1.yyyy, cb3[18].xyzw
  36  mad r0.xyzw, cb3[17].xyzw, r1.xxxx, r0.xyzw
  37  mad r0.xyzw, cb3[19].xyzw, r1.zzzz, r0.xyzw
  38  mad o0.xyzw, cb3[20].xyzw, r1.wwww, r0.xyzw
  39  mad o1.xy, v3.xyxx, cb0[8].xyxx, cb0[8].zwzz
  40  dp3 r0.x, v2.xyzx, cb2[4].xyzx
  41  dp3 r0.y, v2.xyzx, cb2[5].xyzx
  42  dp3 r0.z, v2.xyzx, cb2[6].xyzx
  43  dp3 r0.w, r0.xyzx, r0.xyzx
  44  rsq r0.w, r0.w
  45  mul o2.xyz, r0.wwww, r0.xyzx
  46  mov o4.xyzw, (0, 0, 0, 0)
  47  ret
# instructions=48 raw_fallback=0 declared_len=328
