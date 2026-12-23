# Toooba RVY implementation: 30b7bebf
# Check legacy thread-ID CSR traps and ASR protection for writes.
.4byte 0x78001173 # csrrw x2, legacy mtid, x0
.assert trap == 0x1 "legacy mtid address traps"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x2 "legacy thread-ID address is an illegal instruction"
.4byte 0x58001173 # csrrw x2, legacy stid, x0
.assert trap == 0x1 "legacy stid address traps"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x2 "legacy thread-ID address is an illegal instruction"
.4byte 0x48001173 # csrrw x2, legacy utid, x0
.assert trap == 0x1 "legacy utid address traps"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x2 "legacy thread-ID address is an illegal instruction"
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x37f41073 # csrrw x0, mtidc, x8
.4byte 0x000101b7 # lui x3, 0x10
.4byte 0x2634047b # ypermc x8, x8, x3
.4byte 0x01440067 # jalr x0, 20(x8)
.4byte 0x37f022f3 # csrrs x5, mtidc, x0
.assert trap == 0x0 "a read of mtidc succeeds without ASR"
.4byte 0xf442867b # ytagr x12, x5
.assert rd_wdata == 0x1 "a read without ASR returns a capability"
.4byte 0x37f41073 # csrrw x0, mtidc, x8
.assert trap == 0x1 "a write to mtidc requires ASR"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x2 "a write without ASR raises illegal instruction"
