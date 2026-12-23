# Toooba RVY implementation: 7d0e3e34
# Exercise direct jumps, PCC-relative AUIPC, and odd unsealed indirect addresses.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x020000ef # jal x1, 32
.assert rd_wdata == 0x8000000c "JAL links to the following instruction"
.assert pc_wdata == 0x80000028 "JAL branches to the PCC-relative target"
.4byte 0xf45082fb # ytyper x5, x1, x5
.assert rd_wdata == 0x1 "JAL seals its link in capability mode"
.4byte 0xf44082fb # ytagr x5, x1, x4
.assert rd_wdata == 0x1 "JAL preserves the link tag"
.2byte 0xa011 # c.j +4
.assert pc_wdata == 0x80000034 "compressed direct jump derives its target from the PCC"
.4byte 0x00000517 # auipcc x10, 0
.assert rd_wdata == 0x80000034 "AUIPC uses the target PCC address"
.4byte 0xf44502fb # ytagr x5, x10, x4
.assert rd_wdata == 0x1 "AUIPC preserves the target PCC tag"
.4byte 0x03d444fb # yaddi x9, x8, 61
.4byte 0x003480e7 # jalr x1, 3(x9)
.assert pc_wdata == 0x80000044 "unsealed target allows a nonzero offset and an odd cursor"
.4byte 0x02a00313 # addi x6, x0, 42
.assert rd_wdata == 0x2a "unsealed indirect target executes"
