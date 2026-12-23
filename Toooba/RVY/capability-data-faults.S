# Toooba RVY implementation: 19e665b1
# Check that capability loads and read-modify-write atomics select the RVY causes.
.4byte 0x00001497 # auipc x9, 1
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0x1690847b # yaddrw x8, x1, x9
.4byte 0xe104547b # ybndswi x8, x8, 16
.4byte 0x0104467b # yaddi x12, x8, 16
.4byte 0x010417fb # ly x15, 16(x8)
.assert trap == 0x1 "ly x15, 16(x8) traps on the failed capability check"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x21 "ly x15, 16(x8) reports the RVY cause"
.4byte 0x34302173 # csrrs x2, mtval, x0
.assert rd_wdata == 0x80001010 "ly x15, 16(x8) reports its faulting virtual address"
.4byte 0x5600007b # ymodesw.y
.4byte 0x100637fb # lr.y x15, (x12)
.assert trap == 0x1 "lr.y x15, (x12) traps on the failed capability check"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x21 "lr.y x15, (x12) reports the RVY cause"
.4byte 0x34302173 # csrrs x2, mtval, x0
.assert rd_wdata == 0x80001010 "lr.y x15, (x12) reports its faulting virtual address"
.4byte 0x5600007b # ymodesw.y
.4byte 0x089637fb # amoswap.y x15, x9, (x12)
.assert trap == 0x1 "amoswap.y x15, x9, (x12) traps on the failed capability check"
.4byte 0x34202173 # csrrs x2, mcause, x0
.assert rd_wdata == 0x22 "amoswap.y x15, x9, (x12) reports the RVY cause"
.4byte 0x34302173 # csrrs x2, mtval, x0
.assert rd_wdata == 0x80001010 "amoswap.y x15, x9, (x12) reports its faulting virtual address"
