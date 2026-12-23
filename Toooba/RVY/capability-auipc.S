# Toooba RVY implementation: 7d0e3e34
# Check PCC-relative AUIPC tag clearing with a bounded PCC.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x03c444fb # yaddi x9, x8, 60
.4byte 0xe104d4fb # ybndswi x9, x9, 16
.4byte 0x000480e7 # jalr x1, 0(x9)
.assert pc_wdata == 0x80000040 "jump installs a bounded PCC"
.4byte 0x10000517 # auipcc x10, 0x10000
.assert rd_wdata == 0x90000040 "AUIPC adds the upper immediate to the PCC cursor"
.4byte 0xf44502fb # ytagr x5, x10, x4
.assert rd_wdata == 0x0 "AUIPC clears the tag outside the representable range"
.4byte 0x00000517 # auipcc x10, 0
.4byte 0xf44502fb # ytagr x5, x10, x4
.assert rd_wdata == 0x1 "AUIPC retains the tag for a representable cursor"
