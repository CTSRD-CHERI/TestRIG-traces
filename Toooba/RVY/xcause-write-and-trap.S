# Cause CSR writes preserve all bits. Trap entry replaces the entire selected CSR.
.4byte 0xfff00193 # addi x3, x0, -1
.4byte 0x34219073 # csrw mcause, x3
.4byte 0x14219073 # csrw scause, x3
.4byte 0x34202273 # csrr x4, mcause
.assert rd_wdata == 0xffffffffffffffff "mcause preserves all XLEN bits"
.4byte 0x14202273 # csrr x4, scause
.assert rd_wdata == 0xffffffffffffffff "scause preserves all XLEN bits"
.4byte 0x00100293 # addi x5, x0, 1
.4byte 0x03e29293 # slli x5, x5, 62
.4byte 0x1422b273 # csrrc x4, scause, x5
.assert rd_wdata == 0xffffffffffffffff "CSRRC returns the previous scause value"
.4byte 0x1422a273 # csrrs x4, scause, x5
.assert rd_wdata == 0xbfffffffffffffff "CSRRC clears bit 62 and preserves the interrupt bit"
.4byte 0x14202273 # csrr x4, scause
.assert rd_wdata == 0xffffffffffffffff "CSRRS restores bit 62"
.4byte 0x00000073 # ecall from M mode
.4byte 0x34202273 # csrr x4, mcause
.assert rd_wdata == 0xb "M-mode trap overwrites the entire mcause"
.4byte 0x14202273 # csrr x4, scause
.assert rd_wdata == 0xffffffffffffffff "M-mode trap preserves the separate scause CSR"
.4byte 0x10000193 # addi x3, x0, 0x100
.4byte 0x30219073 # csrw medeleg, x3
.4byte 0x10200073 # sret to U mode
.4byte 0x00000073 # ecall from U mode
.4byte 0x14202273 # csrr x4, scause
.assert rd_wdata == 0x8 "delegated trap overwrites the entire scause"
