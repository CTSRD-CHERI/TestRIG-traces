# Toooba RVY implementation: 7d0e3e34
# Exercise sealed return capabilities and both compressed jump forms.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x03c444fb # yaddi x9, x8, 60
.4byte 0x2e9004fb # yseale x9, x0, x9
.2byte 0x9482 # c.jalr x9
.assert trap == 0x0 "compressed jump may unseal an even sentry"
.assert rd_wdata == 0x80000012 "compressed jump installs the halfword return address"
.assert pc_wdata == 0x80000040 "compressed jump target"
.4byte 0xf45082fb # ytyper x5, x1, x5
.assert rd_wdata == 0x1 "compressed jump seals its return address"
.2byte 0x8082 # c.jr x1
.assert pc_wdata == 0x80000012 "compressed return unseals the link"
.4byte 0x02a00313 # addi x6, x0, 42
.assert rd_wdata == 0x2a "return target executes"
