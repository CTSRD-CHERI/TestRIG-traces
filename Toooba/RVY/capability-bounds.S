# Toooba RVY implementation: dbe13b34
# Exercise exact and rounded bounds, authority limits, and tag clearing.
.4byte 0x00001497 # auipc x9, 1
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0x1690847b # yaddrw x8, x1, x9
.4byte 0x10000193 # addi x3, x0, 256
.4byte 0x3634057b # ybndsw x10, x8, x3
.4byte 0xf405087b # ybaser x16, x10
.assert rd_wdata == 0x80001000 "ybaser x16, x10"
.4byte 0xf425087b # ytopr x16, x10
.assert rd_wdata == 0x80001100 "ytopr x16, x10"
.4byte 0xf435087b # ylenr x16, x10
.assert rd_wdata == 0x100 "ylenr x16, x10"
.4byte 0xf445087b # ytagr x16, x10
.assert rd_wdata == 0x1 "ytagr x16, x10"
.4byte 0x1005467b # yaddi x12, x10, 256
.4byte 0x360606fb # ybndsw x13, x12, x0
.4byte 0xf436887b # ylenr x16, x13
.assert rd_wdata == 0x0 "ylenr x16, x13"
.4byte 0xf446887b # ytagr x16, x13
.assert rd_wdata == 0x1 "ytagr x16, x13"
.4byte 0x00100193 # addi x3, x0, 1
.4byte 0x363606fb # ybndsw x13, x12, x3
.4byte 0xf446887b # ytagr x16, x13
.assert rd_wdata == 0x0 "ytagr x16, x13"
.4byte 0x0ff5467b # yaddi x12, x10, 255
.4byte 0x00200193 # addi x3, x0, 2
.4byte 0x463606fb # ybndsrw x13, x12, x3
.4byte 0xf446887b # ytagr x16, x13
.assert rd_wdata == 0x0 "ytagr x16, x13"
.4byte 0x0014467b # yaddi x12, x8, 1
.4byte 0x000011b7 # lui x3, 1
.4byte 0x363606fb # ybndsw x13, x12, x3
.4byte 0xf406887b # ybaser x16, x13
.assert rd_wdata == 0x80001000 "ybaser x16, x13"
.4byte 0xf426887b # ytopr x16, x13
.assert rd_wdata == 0x80002008 "ytopr x16, x13"
.4byte 0xf446887b # ytagr x16, x13
.assert rd_wdata == 0x0 "ytagr x16, x13"
.4byte 0x463606fb # ybndsrw x13, x12, x3
.4byte 0xf406887b # ybaser x16, x13
.assert rd_wdata == 0x80001000 "ybaser x16, x13"
.4byte 0xf426887b # ytopr x16, x13
.assert rd_wdata == 0x80002008 "ytopr x16, x13"
.4byte 0xf446887b # ytagr x16, x13
.assert rd_wdata == 0x1 "ytagr x16, x13"
.4byte 0x2e80077b # yseale x14, x8
.4byte 0x463706fb # ybndsrw x13, x14, x3
.4byte 0xf446887b # ytagr x16, x13
.assert rd_wdata == 0x0 "ytagr x16, x13"
.4byte 0x0204077b # yhiw x14, x8, x0, construct an untagged capability
.4byte 0x363706fb # ybndsw x13, x14, x3
.4byte 0xf446887b # ytagr x16, x13
.assert rd_wdata == 0x0 "ytagr x16, x13"
