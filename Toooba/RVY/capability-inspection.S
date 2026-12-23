# Toooba RVY implementation: 96d35276
# Inspect a tagged PCC and an untagged capability with raw RVY metadata.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0xf410817b # ypermr x2, x1
.assert rd_wdata == 0xffffff "report the root permissions"
.4byte 0xf470817b # yhir x2, x1
.assert rd_wdata == 0xf01fe80000000000 "encode root metadata in RV64Y layout"
.4byte 0xf400817b # ybaser x2, x1
.assert rd_wdata == 0x0 "ybaser x2, x1"
.4byte 0xf420817b # ytopr x2, x1
.assert rd_wdata == 0xffffffffffffffff "ytopr x2, x1"
.4byte 0xf430817b # ylenr x2, x1
.assert rd_wdata == 0xffffffffffffffff "ylenr x2, x1"
.4byte 0xf440817b # ytagr x2, x1
.assert rd_wdata == 0x1 "ytagr x2, x1"
.4byte 0xf450817b # ytyper x2, x1
.assert rd_wdata == 0x0 "ytyper x2, x1"
.4byte 0xf460817b # ymoder x2, x1
.assert rd_wdata == 0x0 "ymoder x2, x1"
.4byte 0x12300193 # addi x3, x0, 0x123
.4byte 0x0230827b # yhiw x4, x1, x3
.4byte 0xf472017b # yhir x2, x4
.assert rd_wdata == 0x123 "yhir x2, x4"
.4byte 0xf442017b # ytagr x2, x4
.assert rd_wdata == 0x0 "ytagr x2, x4"
.4byte 0xf422017b # ytopr x2, x4
.assert rd_wdata == 0x4000000000000000 "decode bounds on the untagged capability"
.4byte 0x1630827b # yaddrw x4, x1, x3
.assert rd_wdata == 0x123 "replace the address"
.4byte 0xf442017b # ytagr x2, x4
.assert rd_wdata == 1 "preserve the tag when the new address is representable"
.4byte 0x00100193 # addi x3, x0, 1
.4byte 0x03519193 # slli x3, x3, 53
.4byte 0x0230027b # yhiw x4, x0, x3, sets a reserved metadata bit
.4byte 0xf422017b # ytopr x2, x4
.assert rd_wdata == 0 "return zero for malformed capability metadata"
