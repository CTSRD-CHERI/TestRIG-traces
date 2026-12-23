.4byte 0x5600007b # ymodesw.y
.4byte 0x00000517 # auipcc x10, 0
.4byte 0x5610007b # ymodesw.i
.4byte 0x20000313 # addi x6, x0, 512
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x01030313 # addi x6, x6, 16
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x00a3287b # sy x10, 16(x6)
.4byte 0x02a3207b # sy x10, 32(x6)
.assert trap == 0x0 "tagged physical data is initialized"
.4byte 0x20000313 # addi x6, x0, 512
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x00830313 # addi x6, x6, 8
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x08000393 # addi x7, x0, 128
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x00238393 # addi x7, x7, 2
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x40138393 # addi x7, x7, 1025
.4byte 0x00733023 # sd x7, 0(x6)
.4byte 0x20000313 # addi x6, x0, 512
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x00a30313 # addi x6, x6, 10
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x08000393 # addi x7, x0, 128
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x00338393 # addi x7, x7, 3
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x00138393 # addi x7, x7, 1
.4byte 0x00733023 # sd x7, 0(x6)
.4byte 0x20000313 # addi x6, x0, 512
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x00c30313 # addi x6, x6, 12
.4byte 0x00b31313 # slli x6, x6, 11
.4byte 0x00f00393 # addi x7, x0, 15
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x08038393 # addi x7, x7, 128
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x00438393 # addi x7, x7, 4
.4byte 0x00b39393 # slli x7, x7, 11
.4byte 0x0d738393 # addi x7, x7, 215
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
.4byte 0x05000293 # addi x5, x0, 80
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x04028293 # addi x5, x5, 64
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x30029073 # csrw mstatus, x5
.4byte 0x010015fb # ly x11, x0, 16
.assert trap == 0x0 "translated capability load"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x1 "translated capability tag"
.4byte 0x020015fb # ly x11, x0, 32
.assert trap == 0x0 "translated capability load"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x1 "translated capability tag"
.4byte 0x01000293 # addi x5, x0, 16
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x10029073 # csrw sstatus, x5
.4byte 0x010015fb # ly x11, x0, 16
.assert trap == 0x1 "access traps"
.4byte 0x342022f3 # csrr x5, mcause
.assert rd_wdata == 0x23 "fault cause"
.4byte 0x343022f3 # csrr x5, mtval
.assert rd_wdata == 0x10 "faulting virtual address"
