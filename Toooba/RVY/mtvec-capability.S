# YLEN writes also legalize the address and apply normal tag checks.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x17b444fb # yaddi x9, x8, 0x17b
.4byte 0x30549073 # csrw mtvec, x9
.4byte 0x30502573 # csrr x10, mtvec
.assert rd_wdata == 0x80000101 "the capability cursor retains the legalized vector base and mode"
.4byte 0xf44505fb # ytagr x11, x10
.assert rd_wdata == 0x1 "legalizing a representable unsealed vector preserves its tag"
.4byte 0x2e8004fb # yseale x9, x8
.4byte 0x30549073 # csrw mtvec, x9
.4byte 0x30502573 # csrr x10, mtvec
.assert rd_wdata == 0x80000004 "sealed source address is visible with its tag cleared"
.4byte 0xf44505fb # ytagr x11, x10
.assert rd_wdata == 0x0 "a sealed capability written to the trap vector loses its tag"
