# Returning to M-mode preserves MPRV, even though MPP resets to U.
.4byte 0x000201b7 # lui x3, 0x20
.4byte 0x000022b7 # lui x5, 0x2
.4byte 0x80028293 # addi x5, x5, -2048
.4byte 0x0051e2b3 # or x5, x3, x5 (MPRV=1, MPP=M)
.4byte 0x30029073 # csrw mstatus, x5
.4byte 0x30200073 # mret to M
.4byte 0x30002273 # csrr x4, mstatus
.4byte 0x00327233 # and x4, x4, x3
.assert rd_wdata == 0x20000 "MRET preserves MPRV when returning to M-mode"
