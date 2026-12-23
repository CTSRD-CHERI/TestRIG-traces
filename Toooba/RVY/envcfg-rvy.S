# Toooba RVY implementation: 237ee8be
# Check RVY enable, writable FIOM, and the reserved fields of menvcfg and senvcfg.
.4byte 0x30a090f3 # csrrw x1, menvcfg, x1
.assert rd_wdata == 0x200 "menvcfg reset advertises RVY"
.4byte 0x10a02173 # csrrs x2, senvcfg, x0
.assert rd_wdata == 0x200 "senvcfg reset advertises RVY"
.4byte 0xfff00193 # addi x3, x0, -1
.4byte 0x20100213 # addi x4, x0, 0x201
.4byte 0x30a01173 # csrrw x2, menvcfg, x0
.4byte 0x30a19173 # csrrw x2, menvcfg, x3
.assert rd_wdata == 0x200 "menvcfg hardwires Y on after a zero write"
.4byte 0x30a02173 # csrrs x2, menvcfg, x0
.assert rd_wdata == 0x201 "menvcfg accepts FIOM and clears reserved and cache-block bits"
.4byte 0x10a02173 # csrrs x2, senvcfg, x0
.assert rd_wdata == 0x200 "a menvcfg write leaves senvcfg unchanged"
.4byte 0x10a19173 # csrrw x2, senvcfg, x3
.assert rd_wdata == 0x200 "senvcfg writes return the old value"
.4byte 0x10a02173 # csrrs x2, senvcfg, x0
.assert rd_wdata == 0x201 "senvcfg accepts FIOM and clears reserved and cache-block bits"
.4byte 0x30a23173 # csrrc x2, menvcfg, x4
.assert rd_wdata == 0x201 "clearing FIOM and Y returns the old menvcfg value"
.4byte 0x30a02173 # csrrs x2, menvcfg, x0
.assert rd_wdata == 0x200 "menvcfg clears FIOM but retains Y"
.4byte 0x10a02173 # csrrs x2, senvcfg, x0
.assert rd_wdata == 0x201 "senvcfg retains its own FIOM value"
.4byte 0x100002b7 # lui x5, 0x10000
.4byte 0x10a29173 # csrrw x2, senvcfg, x5
.assert rd_wdata == 0x201 "write the obsolete enable bit to senvcfg"
.4byte 0x10a02173 # csrrs x2, senvcfg, x0
.assert rd_wdata == 0x200 "senvcfg ignores the obsolete enable bit and retains Y"
.4byte 0x30a22173 # csrrs x2, menvcfg, x4
.assert rd_wdata == 0x200 "set FIOM with CSRRS"
.4byte 0x30a02173 # csrrs x2, menvcfg, x0
.assert rd_wdata == 0x201 "CSRRS sets the writable FIOM bit"
