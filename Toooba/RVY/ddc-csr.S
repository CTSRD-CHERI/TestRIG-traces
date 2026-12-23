# Toooba RVY implementation: 192f848b
# Check that DDC transfers full capabilities in both pointer modes and supports cursor-only updates.
.4byte 0x03f02273 # csrrs x4, ddc, x0
.4byte 0xf442067b # ytagr x12, x4
.assert rd_wdata == 0x1 "DDC is tagged at reset"
.4byte 0xf412067b # ypermr x12, x4
.assert rd_wdata == 0xffffff "DDC starts with all permissions"
.4byte 0xf472067b # yhir x12, x4
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000417 # auipcc x8, 0
.4byte 0x2e8004fb # yseale x9, x8
.4byte 0x5610007b # ymodesw.i
.4byte 0x03f495f3 # csrrw x11, ddc, x9
.4byte 0x0c45867b # yeq x12, x11, x4
.assert rd_wdata == 0x1 "integer-mode CSRRW returns the old DDC capability"
.4byte 0x03f025f3 # csrrs x11, ddc, x0
.4byte 0x0c95867b # yeq x12, x11, x9
.assert rd_wdata == 0x1 "integer-mode CSRRW writes a full sealed capability"
.4byte 0x5600007b # ymodesw.y
.4byte 0x03f025f3 # csrrs x11, ddc, x0
.4byte 0x0c95867b # yeq x12, x11, x9
.assert rd_wdata == 0x1 "capability-mode CSRRS reads the same DDC capability"
.4byte 0x03f1d5f3 # csrrwi x11, ddc, 3
.4byte 0x0c95867b # yeq x12, x11, x9
.assert rd_wdata == 0x1 "cursor-only writes return the old capability"
.4byte 0x03f025f3 # csrrs x11, ddc, x0
.assert rd_wdata == 0x3 "CSRRWI installs an integer cursor"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x0 "updating a sealed DDC cursor clears the tag"
.4byte 0xf455867b # ytyper x12, x11
.assert rd_wdata == 0x1 "updating a sealed DDC cursor preserves the seal bit"
.4byte 0x03f41073 # csrrw x0, ddc, x8
.4byte 0x03f3d5f3 # csrrwi x11, ddc, 7
.4byte 0x03f025f3 # csrrs x11, ddc, x0
.assert rd_wdata == 0x7 "CSRRWI updates an unsealed cursor"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x1 "a representable cursor update retains the unsealed tag"
.4byte 0x00800193 # addi x3, x0, 8
.4byte 0x03f1a5f3 # csrrs x11, ddc, x3
.assert rd_wdata == 0x7 "CSRRS returns the old DDC cursor"
.4byte 0x03f025f3 # csrrs x11, ddc, x0
.assert rd_wdata == 0xf "CSRRS sets DDC cursor bits"
.4byte 0x03f1b5f3 # csrrc x11, ddc, x3
.assert rd_wdata == 0xf "CSRRC returns the old DDC cursor"
.4byte 0x03f025f3 # csrrs x11, ddc, x0
.assert rd_wdata == 0x7 "CSRRC clears DDC cursor bits"
.4byte 0xf445867b # ytagr x12, x11
.assert rd_wdata == 0x1 "cursor-only DDC set and clear preserve a representable unsealed tag"
.4byte 0x03f21073 # csrrw x0, ddc, x4
