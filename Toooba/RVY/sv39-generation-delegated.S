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
.4byte 0x01000293 # addi x5, x0, 16
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x04028293 # addi x5, x5, 64
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x30029073 # csrw mstatus, x5
.4byte 0x01000293 # addi x5, x0, 16
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x30029073 # csrw mstatus, x5
.4byte 0x00400293 # addi x5, x0, 4
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x00b29293 # slli x5, x5, 11
.4byte 0x30229073 # csrw medeleg, x5
.4byte 0x10200073 # sret
.4byte 0x010015fb # ly x11, x0, 16
.assert trap == 0x1 "U-mode load traps"
.4byte 0x142022f3 # csrr x5, scause
.assert rd_wdata == 0x23 "capability page fault delegated to S mode"
.4byte 0x143022f3 # csrr x5, stval
.assert rd_wdata == 0x10 "S-mode faulting virtual address"
