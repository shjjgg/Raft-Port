# Grass.p0.35.dxbc  program_type=1 sm4.0 dwords=398
   0  dclconstantbuffer cb0[9].xyzw
   1  dclconstantbuffer cb1[1].xyzw
   2  dclconstantbuffer cb2[46].xyzw
   3  dclconstantbuffer cb3[7].xyzw
   4  dclconstantbuffer cb4[21].xyzw
   5  dclsampler s0
   6  dclresource t0  ; extra=21845
   7  dclinput v0.xyzw
   8  dclinput v2.xyz
   9  dclinput v3.xy
  10  dclinput v7.x
  11  dcloutputsiv o0.xyzw  ; extra=1
  12  dcloutput o1.xy
  13  dcloutput o2.xyz
  14  dcloutput o3.xyz
  15  dcloutput o4.xyzw
  16  dcloutput o5.xyz
  17  dcltemps   ; extra=2
  18  mul r0.xy, v0.yyyy, cb3[1].xzxx
  19  mad r0.xy, cb3[0].xzxx, v0.xxxx, r0.xyxx
  20  mad r0.xy, cb3[2].xzxx, v0.zzzz, r0.xyxx
  21  mad r0.xy, cb3[3].xzxx, v0.wwww, r0.xyxx
  22  mul r0.zw, r0.xxxy, cb0[4].xxxx
  23  mul r1.x, cb0[4].y, cb1[0].y
  24  mad r0.zw, r1.xxxx, (0, 0, 1.2, 1.2), r0.zzzw
  25  mad r0.xy, r0.xyxx, cb0[4].xxxx, r1.xxxx
  26  samplel r1.xyzw, r0.xyxx, t0.xyzw, s0  ; extra=16385,0
  27  samplel r0.xyzw, r0.zwzz, t0.xyzw, s0  ; extra=16385,0
  28  mov r1.z, r0.x
  29  mov r1.y, (0)
  30  mul r0.xyz, r1.xyzx, v7.xxxx
  31  mad r0.xyz, r0.xyzx, cb0[4].zzzz, v0.xyzx
  32  mul r1.xyzw, r0.yyyy, cb3[1].xyzw
  33  mad r1.xyzw, cb3[0].xyzw, r0.xxxx, r1.xyzw
  34  mad r0.xyzw, cb3[2].xyzw, r0.zzzz, r1.xyzw
  35  add r1.xyzw, r0.xyzw, cb3[3].xyzw
  36  mad o3.xyz, cb3[3].xyzx, v0.wwww, r0.xyzx
  37  mul r0.xyzw, r1.yyyy, cb4[18].xyzw
  38  mad r0.xyzw, cb4[17].xyzw, r1.xxxx, r0.xyzw
  39  mad r0.xyzw, cb4[19].xyzw, r1.zzzz, r0.xyzw
  40  mad o0.xyzw, cb4[20].xyzw, r1.wwww, r0.xyzw
  41  mad o1.xy, v3.xyxx, cb0[8].xyxx, cb0[8].zwzz
  42  dp3 r0.x, v2.xyzx, cb3[4].xyzx
  43  dp3 r0.y, v2.xyzx, cb3[5].xyzx
  44  dp3 r0.z, v2.xyzx, cb3[6].xyzx
  45  dp3 r0.w, r0.xyzx, r0.xyzx
  46  rsq r0.w, r0.w
  47  mul r0.xyz, r0.wwww, r0.xyzx
  48  mov o2.xyz, r0.xyzx
  49  mov o4.xyzw, (0, 0, 0, 0)
  50  mul r0.w, r0.y, r0.y
  51  mad r0.w, r0.x, r0.x, -r0.w
  52  mul r1.xyzw, r0.yzzx, r0.xyzz
  53  dp4 r0.x, cb2[42].xyzw, r1.xyzw
  54  dp4 r0.y, cb2[43].xyzw, r1.xyzw
  55  dp4 r0.z, cb2[44].xyzw, r1.xyzw
  56  mad o5.xyz, cb2[45].xyzx, r0.wwww, r0.xyzx
  57  ret
# instructions=58 raw_fallback=0 declared_len=398
