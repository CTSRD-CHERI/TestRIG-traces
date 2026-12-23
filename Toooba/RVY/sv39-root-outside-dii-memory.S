.4byte 0x10000293 # addi x5, x0, 256
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x10128293 # addi x5, x5, 257
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x18029073 # csrw satp, x5
.4byte 0x12000073 # sfence.vma x0, x0
.4byte 0x10200073 # sret
.4byte 0x01003583 # ld x11, x0, 16
.assert trap == 0x1 "access traps"
.4byte 0x342022f3 # csrr x5, mcause
.assert rd_wdata == 0x5 "fault cause"
.4byte 0x343022f3 # csrr x5, mtval
.assert rd_wdata == 0x10 "faulting virtual address"
