# Toooba RVY implementation: 192f848b
# Check that integer-mode loads use the bounds of the newly written DDC and the absolute integer address.
.4byte 0x00001517 # auipc x10, 1
.4byte 0x02a00593 # addi x11, x0, 42
.4byte 0x00b53023 # sd x11, 0(x10)
.4byte 0x03f02273 # csrrs x4, ddc, x0
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x16a4047b # yaddrw x8, x8, x10
.4byte 0xe104547b # ybndswi x8, x8, 16
.4byte 0x0084447b # yaddi x8, x8, 8
.4byte 0x5610007b # ymodesw.i
.4byte 0x03f41073 # csrrw x0, ddc, x8
.4byte 0x03f022f3 # csrrs x5, ddc, x0
.assert rd_wdata == 0x80001008 "DDC has a nonzero cursor within its bounds"
.4byte 0x0c82867b # yeq x12, x5, x8
.assert rd_wdata == 0x1 "integer-mode CSRRW installs the bounded DDC"
.4byte 0x00053603 # ld x12, 0(x10)
.assert rd_wdata == 0x2a "the integer load uses the absolute address"
.4byte 0x03f01073 # csrrw x0, ddc, x0
.4byte 0x5600007b # ymodesw.y
.4byte 0xff843603 # ld x12, -8(x8)
.assert rd_wdata == 0x2a "a capability-mode load uses its explicit authority with DDC cleared"
.4byte 0x03f21073 # csrrw x0, ddc, x4
