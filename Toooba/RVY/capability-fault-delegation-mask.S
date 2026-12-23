# Toooba RVY implementation: 19e665b1
# The RVY instruction, load, and store capability fault bits are writable in medeleg.
.4byte 0x00700193 # addi x3, x0, 7
.4byte 0x02019193 # slli x3, x3, 32
.4byte 0x30219073 # csrrw x0, medeleg, x3
.4byte 0x302022f3 # csrrs x5, medeleg, x0
.assert rd_wdata == 0x700000000 "medeleg accepts the three RVY capability fault bits"
.4byte 0x3021b2f3 # csrrc x5, medeleg, x3
.assert rd_wdata == 0x700000000 "clearing medeleg returns the old fault delegation bits"
.4byte 0x302022f3 # csrrs x5, medeleg, x0
.assert rd_wdata == 0 "medeleg clears all three RVY capability fault bits"
