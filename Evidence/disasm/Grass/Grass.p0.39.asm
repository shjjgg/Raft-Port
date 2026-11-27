# Grass.p0.39.dxbc  program_type=1 sm4.0 dwords=472
   0  dclconstantbuffer cb0[9].xyzw
   1  dclconstantbuffer cb1[1].xyzw
   2  dclconstantbuffer cb2[21].xyzw
   3  dclconstantbuffer cb3[1].xyzw
   4  dclconstantbuffer cb4[15].xyzw
   5  dclconstantbuffer cb5[14].xyzw
   6  dclsampler s0
   7  dclresource t0  ; extra=21845
   8  dclinput v0.xyzw
   9  dclinput v2.xyz
  10  dclinput v3.xy
  11  dclinput v7.x
  12  dclinputsgv v8.x  ; extra=8
  13  dcloutputsiv o0.xyzw  ; extra=1
  14  dcloutput o1.xy
  15  dcloutput o2.xyz
  16  dcloutput o3.xyz
  17  dcloutput o4.xyzw
  18  dcloutput o5.xyz
  19  dcloutput o6.x
  20  dcltemps   ; extra=3
  21  mov r0.y, (0)
  22  mul r0.w, cb0[4].y, cb1[0].y
  23  iadd r1.x, v8.x, cb3[0].x
  24  ishl r1.y, r1.x, (3)
  25  imul null, r1.x, r1.x  ; extra=16385,7
  26  mul r1.zw, v0.yyyy, cb4[r1.y+1].xxxz
  27  mad r1.zw, cb4[r1.y].xxxz, v0.xxxx, r1.zzzw
  28  mad r1.zw, cb4[r1.y+2].xxxz, v0.zzzz, r1.zzzw
  29  mad r1.zw, cb4[r1.y+3].xxxz, v0.wwww, r1.zzzw
  30  mul r2.xy, r1.zwzz, cb0[4].xxxx
  31  mad r1.zw, r1.zzzw, cb0[4].xxxx, r0.wwww
  32  mad r2.xy, r0.wwww, (1.2, 1.2, 0, 0), r2.xyxx
  33  samplel r2.xyzw, r2.xyxx, t0.xyzw, s0  ; extra=16385,0
  34  mov r0.z, r2.x
  35  samplel r2.xyzw, r1.zwzz, t0.xyzw, s0  ; extra=16385,0
  36  mov r0.x, r2.x
  37  mul r0.xyz, r0.xyzx, v7.xxxx
  38  mad r0.xyz, r0.xyzx, cb0[4].zzzz, v0.xyzx
  39  mul r2.xyzw, r0.yyyy, cb4[r1.y+1].xyzw
  40  mad r2.xyzw, cb4[r1.y].xyzw, r0.xxxx, r2.xyzw
  41  mad r0.xyzw, cb4[r1.y+2].xyzw, r0.zzzz, r2.xyzw
  42  add r2.xyzw, r0.xyzw, cb4[r1.y+3].xyzw
  43  mad o3.xyz, cb4[r1.y+3].xyzx, v0.wwww, r0.xyzx
  44  mul r0.xyzw, r2.yyyy, cb2[18].xyzw
  45  mad r0.xyzw, cb2[17].xyzw, r2.xxxx, r0.xyzw
  46  mad r0.xyzw, cb2[19].xyzw, r2.zzzz, r0.xyzw
  47  mad o0.xyzw, cb2[20].xyzw, r2.wwww, r0.xyzw
  48  mad o1.xy, v3.xyxx, cb0[8].xyxx, cb0[8].zwzz
  49  dp3 r0.x, v2.xyzx, cb4[r1.y+4].xyzx
  50  dp3 r0.y, v2.xyzx, cb4[r1.y+5].xyzx
  51  dp3 r0.z, v2.xyzx, cb4[r1.y+6].xyzx
  52  dp3 r0.w, r0.xyzx, r0.xyzx
  53  rsq r0.w, r0.w
  54  mul r0.xyz, r0.wwww, r0.xyzx
  55  mov o2.xyz, r0.xyzx
  56  mov o4.xyzw, (0, 0, 0, 0)
  57  mul r0.w, r0.y, r0.y
  58  mad r0.w, r0.x, r0.x, -r0.w
  59  mul r2.xyzw, r0.yzzx, r0.xyzz
  60  dp4 r0.x, cb5[r1.x+3].xyzw, r2.xyzw
  61  dp4 r0.y, cb5[r1.x+4].xyzw, r2.xyzw
  62  dp4 r0.z, cb5[r1.x+5].xyzw, r2.xyzw
  63  mad o5.xyz, cb5[r1.x+6].xyzx, r0.wwww, r0.xyzx
  64  mov o6.x, v8.x
  65  ret
# instructions=66 raw_fallback=0 declared_len=472
