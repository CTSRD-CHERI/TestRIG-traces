# Toooba RVY implementation: 19e665b1
# The RVY profile has no architectural mtval2 or stval2.
.4byte 0x34b119f3 # csrrw x19, mtval2, x2
.assert trap == 0x1 "csrrw x19, mtval2, x2 traps"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x2 "a reserved CSR raises illegal instruction"
.4byte 0x34302173 # csrrs x2, mtval, x0
.assert rd_wdata == 0x34b119f3 "mtval receives the illegal CSR instruction"
.4byte 0x34b022f3 # csrrs x5, mtval2, x0
.assert trap == 0x1 "csrrs x5, mtval2, x0 traps"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x2 "a reserved CSR raises illegal instruction"
.4byte 0x34302173 # csrrs x2, mtval, x0
.assert rd_wdata == 0x34b022f3 "mtval receives the illegal CSR instruction"
.4byte 0x14b112f3 # csrrw x5, stval2, x2
.assert trap == 0x1 "csrrw x5, stval2, x2 traps"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x2 "a reserved CSR raises illegal instruction"
.4byte 0x34302173 # csrrs x2, mtval, x0
.assert rd_wdata == 0x14b112f3 "mtval receives the illegal CSR instruction"
.4byte 0x14b022f3 # csrrs x5, stval2, x0
.assert trap == 0x1 "csrrs x5, stval2, x0 traps"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x2 "a reserved CSR raises illegal instruction"
.4byte 0x34302173 # csrrs x2, mtval, x0
.assert rd_wdata == 0x14b022f3 "mtval receives the illegal CSR instruction"
