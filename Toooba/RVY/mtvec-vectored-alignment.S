# Sail aligns the vectored trap base while preserving MODE=1.
.4byte 0x01900193 # addi x3, x0, 25
.4byte 0x30519073 # csrw mtvec, x3
.4byte 0x30502273 # csrr x4, mtvec
.assert rd_wdata == 0x1 "vectored trap-base alignment"
