# Toooba RVY implementation: 8af083bd
# Use the RVY encodings directly so replay needs no RISC-V assembler.
.4byte 0x00700093 # addi x1, x0, 7
.4byte 0x5600007b # ymodesw.y
.assert trap == 0 "enter capability pointer mode"
.4byte 0xfff0417b # yaddi x2, x0, -1
.assert rd_wdata == 0xffffffffffffffff "sign-extend the immediate"
.4byte 0x061101fb # yadd x3, x2, x1
.assert rd_wdata == 6 "add an integer register to the pointer address"
.4byte 0x0601827b # ymv x4, x3
.assert rd_wdata == 6 "copy the pointer"
.4byte 0x5610007b # ymodesw.i
.assert trap == 0 "return to integer pointer mode"
