.4byte 0x000201b7 # lui x3, 0x20, setting MPRV
.4byte 0x30019073 # csrw mstatus, x3 (MPP=U)
.4byte 0x30200073 # mret to U
.4byte 0x00000073 # ecall to M
.4byte 0x30002273 # csrr x4, mstatus
.4byte 0x00327233 # and x4, x4, x3
.assert rd_wdata == 0x0 "MRET clears MPRV when returning below M mode"
