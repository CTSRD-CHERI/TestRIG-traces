# The supervisor vector CSR follows the same alignment rules as mtvec.
.4byte 0x27b00193 # addi x3, x0, 0x27b
.4byte 0x10519073 # csrw stvec, x3
.4byte 0x10502273 # csrr x4, stvec
.assert rd_wdata == 0x201 "stvec clears the low base bits and preserves MODE=1"
.4byte 0x10000193 # addi x3, x0, 0x100
.4byte 0x30219073 # csrw medeleg, x3
.4byte 0x10200073 # sret
.4byte 0x00000073 # ecall
.assert pc_wdata == 0x200 "the delegated U-mode ecall uses the aligned stvec base"
.4byte 0x14202273 # csrr x4, scause
.assert rd_wdata == 0x8 "the trap was delegated to supervisor mode"
