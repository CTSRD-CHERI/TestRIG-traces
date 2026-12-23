# Toooba RVY implementation: 192f848b
# Check the legacy DDC trap and access to RVY DDC with a PCC that lacks ASR.
.4byte 0x416210f3 # csrrw x1, ddc_legacy, x4
.assert trap == 0x1 "legacy DDC address traps"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x2 "legacy DDC address is an illegal instruction"
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x000101b7 # lui x3, 0x10
.4byte 0x2634047b # ypermc x8, x8, x3
.4byte 0x01040067 # jalr x0, 16(x8)
.4byte 0x03f41273 # csrrw x4, ddc, x8
.assert trap == 0x0 "a DDC write can succeed without ASR"
.4byte 0x03f025f3 # csrrs x11, ddc, x0
.assert trap == 0x0 "a DDC read can succeed without ASR"
.4byte 0x0c85867b # yeq x12, x11, x8
.assert rd_wdata == 0x1 "DDC retains the capability written without ASR"
.4byte 0x03f21073 # csrrw x0, ddc, x4
