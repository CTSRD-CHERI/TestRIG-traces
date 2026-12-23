# Toooba RVY implementation: 7d0e3e34
# Leave capability mode through a sentry and check integer jump links.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x03c444fb # yaddi x9, x8, 60
.4byte 0x00100193 # addi x3, x0, 1
.4byte 0x563484fb # ymodew x9, x9, x3
.4byte 0x2e9004fb # yseale x9, x0, x9
.4byte 0x000480e7 # jalr x1, 0(x9)
.assert pc_wdata == 0x80000040 "jump installs the sentry PCC"
.4byte 0x00000517 # auipc x10, 0
.assert rd_wdata == 0x80000040 "integer AUIPC reports the target address"
.4byte 0xf44502fb # ytagr x5, x10, x4
.assert rd_wdata == 0x0 "integer AUIPC produces an untagged result"
.4byte 0xf44082fb # ytagr x5, x1, x4
.assert rd_wdata == 0x1 "capability jump produced a tagged link in the prior mode"
.4byte 0x010000ef # jal x1, 16
.assert rd_wdata == 0x80000050 "integer JAL links to the next instruction"
.assert pc_wdata == 0x8000005c "integer JAL computes its target from PC"
.4byte 0xf44082fb # ytagr x5, x1, x4
.assert rd_wdata == 0x0 "integer JAL has an untagged link"
.4byte 0x02000513 # addi x10, x0, 32
.2byte 0x9502 # c.jalr x10
.assert rd_wdata == 0x80000066 "integer compressed link advances by two"
.assert pc_wdata == 0x20 "integer compressed jump uses the integer cursor"
.4byte 0xf44082fb # ytagr x5, x1, x4
.assert rd_wdata == 0x0 "integer compressed link is untagged"
