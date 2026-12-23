# Toooba RVY implementation: 7d0e3e34
# jalr retires and writes its link before a capability instruction access fault.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x03c444fb # yaddi x9, x8, 60
.4byte 0x000201b7 # lui x3, 0x20
.4byte 0x263484fb # ypermc x9, x9, x3
.4byte 0x000480e7 # jalr x1, 0(x9)
.assert trap == 0x0 "jump retires"
.assert rd_wdata == 0x80000018 "link points to the following instruction"
.assert pc_wdata == 0x80000040 "jump installs the aligned target address"
.4byte 0x00000013 # nop at target
.assert trap == 0x1 "target fetch traps"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 0x20 "instruction capability fault"
.4byte 0x341022f3 # csrrs x5, mepc, x0
.assert rd_wdata == 0x80000040 "mepc points to the faulting target"
.4byte 0x343022f3 # csrrs x5, mtval, x0
.assert rd_wdata == 0x0 "instruction capability fault clears mtval"
.4byte 0xf45082fb # ytyper x5, x1, x5
.assert rd_wdata == 0x1 "link was sealed before the fetch fault"
.4byte 0xf44082fb # ytagr x5, x1, x4
.assert rd_wdata == 0x1 "link tag survived the fetch fault"
