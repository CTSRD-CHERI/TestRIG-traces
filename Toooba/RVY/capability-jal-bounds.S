# Toooba RVY implementation: 7d0e3e34
# An out-of-bounds JAL retires and the target fetch raises cause 32.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x03c444fb # yaddi x9, x8, 60
.4byte 0xe044d4fb # ybndswi x9, x9, 4
.4byte 0x00048067 # jalr x0, 0(x9)
.assert pc_wdata == 0x80000040 "jump installs a one-instruction PCC"
.4byte 0x008000ef # jal x1, 8
.assert rd_wdata == 0x80000044 "direct jump writes a link before the target fault"
.assert trap == 0x0 "transfer retires"
.assert pc_wdata == 0x80000048 "transfer writes the target cursor"
.4byte 0x00000013 # nop at target
.assert trap == 0x1 "target fetch traps"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 0x20 "instruction capability fault"
.4byte 0x341022f3 # csrrs x5, mepc, x0
.assert rd_wdata == 0x80000048 "mepc points to the faulting target"
