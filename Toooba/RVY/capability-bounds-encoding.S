# Toooba RVY implementation: dbe13b34
# Check the immediate encodings and alignment-mask exponent boundaries.
.4byte 0x00001497 # auipc x9, 1
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0x1690847b # yaddrw x8, x1, x9
.4byte 0xe004567b # ybndswi x12, x8, 4096
.4byte 0xf436087b # ylenr x16, x12
.assert rd_wdata == 0x1000 "ylenr x16, x12"
.4byte 0xf446087b # ytagr x16, x12
.assert rd_wdata == 0x1 "ytagr x16, x12"
.4byte 0xe014567b # ybndswi x12, x8, 1
.4byte 0xf436087b # ylenr x16, x12
.assert rd_wdata == 0x1 "ylenr x16, x12"
.4byte 0xf446087b # ytagr x16, x12
.assert rd_wdata == 0x1 "ytagr x16, x12"
.4byte 0xeff4567b # ybndswi x12, x8, 255
.4byte 0xf436087b # ylenr x16, x12
.assert rd_wdata == 0xff "ylenr x16, x12"
.4byte 0xf446087b # ytagr x16, x12
.assert rd_wdata == 0x1 "ytagr x16, x12"
.4byte 0xf004567b # ybndswi x12, x8, 256
.4byte 0xf436087b # ylenr x16, x12
.assert rd_wdata == 0x100 "ylenr x16, x12"
.4byte 0xf446087b # ytagr x16, x12
.assert rd_wdata == 0x1 "ytagr x16, x12"
.4byte 0xf104567b # ybndswi x12, x8, 264
.4byte 0xf436087b # ylenr x16, x12
.assert rd_wdata == 0x108 "ylenr x16, x12"
.4byte 0xf446087b # ytagr x16, x12
.assert rd_wdata == 0x1 "ytagr x16, x12"
.4byte 0xf0f4567b # ybndswi x12, x8, 496
.4byte 0xf436087b # ylenr x16, x12
.assert rd_wdata == 0x1f0 "ylenr x16, x12"
.4byte 0xf446087b # ytagr x16, x12
.assert rd_wdata == 0x1 "ytagr x16, x12"
.4byte 0xf1f4567b # ybndswi x12, x8, 504
.4byte 0xf436087b # ylenr x16, x12
.assert rd_wdata == 0x1f8 "ylenr x16, x12"
.4byte 0xf446087b # ytagr x16, x12
.assert rd_wdata == 0x1 "ytagr x16, x12"
.4byte 0xf204567b # ybndswi x12, x8, 512
.4byte 0xf436087b # ylenr x16, x12
.assert rd_wdata == 0x200 "ylenr x16, x12"
.4byte 0xf446087b # ytagr x16, x12
.assert rd_wdata == 0x1 "ytagr x16, x12"
.4byte 0xfff4567b # ybndswi x12, x8, 4080
.4byte 0xf436087b # ylenr x16, x12
.assert rd_wdata == 0xff0 "ylenr x16, x12"
.4byte 0xf446087b # ytagr x16, x12
.assert rd_wdata == 0x1 "ytagr x16, x12"
.4byte 0x00000193 # addi x3, x0, 0
.4byte 0xf001867b # yamask x12, x3, length 0x0
.assert rd_wdata == 0xffffffffffffffff "yamask x12, x3, length 0x0"
.4byte 0x00100193 # addi x3, x0, 1
.4byte 0x00b19193 # slli x3, x3, 11
.4byte 0x7ff18193 # addi x3, x3, 2047
.4byte 0xf001867b # yamask x12, x3, length 0xfff
.assert rd_wdata == 0xffffffffffffffff "yamask x12, x3, length 0xfff"
.4byte 0x00200193 # addi x3, x0, 2
.4byte 0x00b19193 # slli x3, x3, 11
.4byte 0xf001867b # yamask x12, x3, length 0x1000
.assert rd_wdata == 0xfffffffffffffff8 "yamask x12, x3, length 0x1000"
.4byte 0x00300193 # addi x3, x0, 3
.4byte 0x00b19193 # slli x3, x3, 11
.4byte 0x7ff18193 # addi x3, x3, 2047
.4byte 0xf001867b # yamask x12, x3, length 0x1fff
.assert rd_wdata == 0xfffffffffffffff0 "yamask x12, x3, length 0x1fff"
.4byte 0x00400193 # addi x3, x0, 4
.4byte 0x00b19193 # slli x3, x3, 11
.4byte 0xf001867b # yamask x12, x3, length 0x2000
.assert rd_wdata == 0xfffffffffffffff0 "yamask x12, x3, length 0x2000"
.4byte 0xfff00193 # addi x3, x0, -1
.4byte 0xf001867b # yamask x12, x3, length 0xffffffffffffffff
.assert rd_wdata == 0xff80000000000000 "yamask x12, x3, length 0xffffffffffffffff"
.4byte 0xf011867b # reserved yamask with nonzero rs2
.assert trap == 1 "reserved YAMASK traps"
