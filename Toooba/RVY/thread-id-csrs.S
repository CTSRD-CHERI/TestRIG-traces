# Toooba RVY implementation: 30b7bebf
# Check full capability transfers in both pointer modes and XLEN updates to thread-ID CSRs.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x2e8004fb # yseale x9, x8
.4byte 0x0044457b # yaddi x10, x8, 4
.4byte 0x5610007b # ymodesw.i
.4byte 0x37f415f3 # csrrw x11, mtidc, x8
.assert rd_wdata == 0x0 "mtidc is initially null"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x0 "mtidc starts with a clear tag"
.4byte 0x37f025f3 # csrrs x11, mtidc, x0
.4byte 0x0c85867b # yeq x12, x11, x8
.assert rd_wdata == 0x1 "mtidc preserves the full value in integer pointer mode"
.4byte 0x17f495f3 # csrrw x11, stidc, x9
.assert rd_wdata == 0x0 "stidc is initially null"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x0 "stidc starts with a clear tag"
.4byte 0x17f025f3 # csrrs x11, stidc, x0
.4byte 0x0c95867b # yeq x12, x11, x9
.assert rd_wdata == 0x1 "stidc preserves the full value in integer pointer mode"
.4byte 0x07f515f3 # csrrw x11, utidc, x10
.assert rd_wdata == 0x0 "utidc is initially null"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x0 "utidc starts with a clear tag"
.4byte 0x07f025f3 # csrrs x11, utidc, x0
.4byte 0x0ca5867b # yeq x12, x11, x10
.assert rd_wdata == 0x1 "utidc preserves the full value in integer pointer mode"
.4byte 0x5600007b # ymodesw.y
.4byte 0x37f025f3 # csrrs x11, mtidc, x0
.4byte 0x0c85867b # yeq x12, x11, x8
.assert rd_wdata == 0x1 "mtidc preserves the full value in capability pointer mode"
.4byte 0x17f025f3 # csrrs x11, stidc, x0
.4byte 0x0c95867b # yeq x12, x11, x9
.assert rd_wdata == 0x1 "stidc preserves the full value in capability pointer mode"
.4byte 0x07f025f3 # csrrs x11, utidc, x0
.4byte 0x0ca5867b # yeq x12, x11, x10
.assert rd_wdata == 0x1 "utidc preserves the full value in capability pointer mode"
.4byte 0x37f495f3 # csrrw x11, mtidc, x9
.4byte 0x0c85867b # yeq x12, x11, x8
.assert rd_wdata == 0x1 "CSRRW returns the old capability"
.4byte 0x37f025f3 # csrrs x11, mtidc, x0
.4byte 0x0c95867b # yeq x12, x11, x9
.assert rd_wdata == 0x1 "a capability-mode write preserves a sealed value"
.4byte 0x17f1d5f3 # csrrwi x11, stidc, 3
.4byte 0x0c95867b # yeq x12, x11, x9
.assert rd_wdata == 0x1 "an immediate write returns the old sealed value"
.4byte 0x17f025f3 # csrrs x11, stidc, x0
.assert rd_wdata == 0x3 "the immediate write changes the cursor"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x0 "an address-only write clears the tag on a sealed capability"
.4byte 0x07f3d5f3 # csrrwi x11, utidc, 7
.4byte 0x07f025f3 # csrrs x11, utidc, x0
.assert rd_wdata == 0x7 "the immediate write supplies the unsealed cursor"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x1 "a representable update to an unsealed capability retains the tag"
.4byte 0x00800193 # addi x3, x0, 8
.4byte 0x07f1a5f3 # csrrs x11, utidc, x3
.assert rd_wdata == 0x7 "CSRRS returns the old cursor"
.4byte 0x07f025f3 # csrrs x11, utidc, x0
.assert rd_wdata == 0xf "CSRRS sets cursor bits"
.4byte 0x07f1b5f3 # csrrc x11, utidc, x3
.assert rd_wdata == 0xf "CSRRC returns the old cursor"
.4byte 0x07f025f3 # csrrs x11, utidc, x0
.assert rd_wdata == 0x7 "CSRRC clears cursor bits"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x1 "CSRRS and CSRRC preserve the unsealed tag"
.4byte 0xe10456fb # ybndswi x13, x8, 16
.4byte 0x07f69073 # csrrw x0, utidc, x13
.4byte 0x07f025f3 # csrrs x11, utidc, x0
.4byte 0x0cd5867b # yeq x12, x11, x13
.assert rd_wdata == 0x1 "the CSR preserves a bounded capability"
.4byte 0x010001b7 # lui x3, 0x1000
.4byte 0x07f1a073 # csrrs x0, utidc, x3
.4byte 0x07f025f3 # csrrs x11, utidc, x0
.assert rd_wdata == 0x81000004 "an unrepresentable cursor is written"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x0 "an unrepresentable cursor clears the tag"
