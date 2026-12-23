# An inaccessible Sv39 root causes a store access fault with the original VA.
.4byte 0x00100293 # addi x5, x0, 1
.4byte 0x01f29293 # slli x5, x5, 31
.4byte 0x01f29293 # slli x5, x5, 31
.4byte 0x00129293 # slli x5, x5, 1
.4byte 0x18029073 # csrrw x0, satp, x5
.4byte 0x12000073 # sfence.vma x0, x0
.4byte 0x10200073 # sret
.4byte 0x00002823 # sw x0, 16(x0)
.assert trap == 0x1 "store traps"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 0x7 "store access fault"
.4byte 0x343022f3 # csrrs x5, mtval, x0
.assert rd_wdata == 0x10 "original virtual address"
