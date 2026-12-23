# Toooba RVY implementation: 3bf5ad3a
# Capability atomics require natural alignment; LR.Y reserves nonzero rs2.
.4byte 0x00001497 # auipc x9, 1
.4byte 0x00148493 # addi x9, x9, 1, misalign the address
.4byte 0x1004b5fb # lr.y
.assert trap == 1 "lr.y traps"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 5 "lr.y reports the expected cause"
.4byte 0x1804b5fb # sc.y
.assert trap == 1 "sc.y traps"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 7 "sc.y reports the expected cause"
.4byte 0x0804b5fb # amoswap.y
.assert trap == 1 "amoswap.y traps"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 7 "amoswap.y reports the expected cause"
.4byte 0x1014b5fb # reserved lr.y with nonzero rs2
.assert trap == 1 "reserved lr.y with nonzero rs2 traps"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 2 "reserved lr.y with nonzero rs2 reports the expected cause"
