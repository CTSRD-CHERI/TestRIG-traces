# Trap-vector writes use the CVA6 mode and alignment rules in the pinned Sail model.
.4byte 0x1ae00193 # addi x3, x0, 0x1ae
.4byte 0x30519073 # csrw mtvec, x3
.4byte 0x30502273 # csrr x4, mtvec
.assert rd_wdata == 0x1ac "direct mode preserves the four-byte aligned base"
.4byte 0x1af00193 # addi x3, x0, 0x1af
.4byte 0x30519273 # csrrw x4, mtvec, x3
.assert rd_wdata == 0x1ac "CSRRW returns the previous direct vector"
.4byte 0x30526273 # csrrsi x4, mtvec, 4
.assert rd_wdata == 0x101 "vectored mode clears the low eight base bits"
.4byte 0x30502273 # csrr x4, mtvec
.assert rd_wdata == 0x101 "setting base bits below the vector alignment has no effect"
.4byte 0x00000073 # ecall
.assert pc_wdata == 0x100 "a synchronous exception uses the aligned base in vectored mode"
.4byte 0x3050f273 # csrrci x4, mtvec, 1
.assert rd_wdata == 0x101 "CSRRCI returns the previous vectored value"
.4byte 0x30502273 # csrr x4, mtvec
.assert rd_wdata == 0x100 "clearing mode leaves the aligned direct base"
