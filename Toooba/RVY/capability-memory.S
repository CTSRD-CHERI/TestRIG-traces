# Toooba RVY implementation: ec9c1a6c
# Exercise capability memory addressing, signed offsets, and compressed forms.
.4byte 0x00001497 # auipc x9, 1, integer address of a data slot
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0x1690847b # yaddrw x8, x1, x9, tagged authority for the data slot
.4byte 0x0330c57b # yaddi x10, x1, 0x33, make a distinct tagged value
.4byte 0xfea4287b # sy x10, -16(x8)
.4byte 0xff0415fb # ly x11, -16(x8)
.assert rd_wdata == 0x8000003b "ly x11, -16(x8)"
.4byte 0xf44586fb # ytagr x13, x11, reload the tagged value
.assert rd_wdata == 0x1 "ytagr x13, x11, reload the tagged value"
.4byte 0x0604017b # ymv x2, x8, establish a tagged stack pointer
.2byte 0xa808 # c.sy x10, 16(x8)
.2byte 0x280c # c.ly x11, 16(x8)
.assert rd_wdata == 0x8000003b "c.ly x11, 16(x8)"
.4byte 0xf44586fb # ytagr x13, x11, compressed register-based load preserves the tag
.assert rd_wdata == 0x1 "ytagr x13, x11, compressed register-based load preserves the tag"
.2byte 0xb02a # c.sysp x10, 32(x2)
.2byte 0x3602 # c.lysp x12, 32(x2)
.assert rd_wdata == 0x8000003b "c.lysp x12, 32(x2)"
.4byte 0xf44606fb # ytagr x13, x12, compressed stack-based load preserves the tag
.assert rd_wdata == 0x1 "ytagr x13, x12, compressed stack-based load preserves the tag"
.4byte 0x5610007b # ymodesw.i
.4byte 0xff0495fb # ly x11, -16(x9), using DDC
.assert rd_wdata == 0x8000003b "ly x11, -16(x9), using DDC"
.4byte 0xf44586fb # ytagr x13, x11, integer-mode load preserves the tag
.assert rd_wdata == 0x1 "ytagr x13, x11, integer-mode load preserves the tag"
.4byte 0xfe04a87b # sy x0, -16(x9), overwrite with an untagged capability using DDC
.4byte 0xff0495fb # ly x11, -16(x9), read the untagged value
.assert rd_wdata == 0x0 "ly x11, -16(x9), read the untagged value"
.4byte 0xf44586fb # ytagr x13, x11, untagged overwrite clears the memory tag
.assert rd_wdata == 0x0 "ytagr x13, x11, untagged overwrite clears the memory tag"
.4byte 0x5600007b # ymodesw.y
.2byte 0x3602 # c.lysp x12, 32(x2), immediately after the mode switch
.assert rd_wdata == 0x8000003b "compressed load after mode switch"
