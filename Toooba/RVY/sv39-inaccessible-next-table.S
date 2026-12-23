.4byte 0x20000313 # addi x6, x0, 512
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x00830313 # addi x6, x6, 8
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x08000393 # addi x7, x0, 128
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x40038393 # addi x7, x7, 1024
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x00138393 # addi x7, x7, 1
.4byte 0x00733023 # sd x7, 0(x6)
.4byte 0x10000293 # addi x5, x0, 256
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x10028293 # addi x5, x5, 256
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00428293 # addi x5, x5, 4
.4byte 0x18029073 # csrw satp, x5
.4byte 0x12000073 # sfence.vma x0, x0
.4byte 0x10200073 # sret
.4byte 0x01003583 # ld x11, x0, 16
.assert trap == 0x1 "access traps"
.4byte 0x342022f3 # csrr x5, mcause
.assert rd_wdata == 0x5 "fault cause"
.4byte 0x343022f3 # csrr x5, mtval
.assert rd_wdata == 0x10 "faulting virtual address"
