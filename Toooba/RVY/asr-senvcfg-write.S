.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0x00010837 # lui x16, 0x10
.4byte 0x270080fb # ypermc x1, x1, x16 (clear ASR)
.4byte 0x00008067 # jalr x0, x1, 0
.assert trap == 0x0 "the jump retains execute permission"
.4byte 0x10a991f3 # csrrw x3, senvcfg, x19
.assert trap == 0x1 "the PCC needs ASR for this instruction"
.4byte 0x34202273 # csrr x4, mcause
.assert rd_wdata == 0x2 "the denial is an illegal-instruction trap"
.4byte 0x34302273 # csrr x4, mtval
.assert rd_wdata == 0x10a991f3 "mtval records the denied instruction"
