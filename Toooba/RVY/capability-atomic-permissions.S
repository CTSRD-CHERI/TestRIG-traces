# Toooba RVY implementation: 3bf5ad3a
# Check the capability permissions applied to LR, SC, and the read and write halves of AMOSWAP.
.4byte 0x00001497 # auipc x9, 1, form an integer address
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0x1690847b # yaddrw x8, x1, x9, form tagged authority
.4byte 0x0330c57b # yaddi x10, x1, 0x33
.4byte 0x0550c5fb # yaddi x11, x1, 0x55
.4byte 0x00a4207b # sy x10, 0(x8)
.4byte 0x02000193 # addi x3, x0, 32, mask C
.4byte 0x2634067b # ypermc x12, x8, x3, clear C in the authority
.4byte 0x100637fb # lr.y x15, (x12) without C
.assert rd_wdata == 0x8000003b "lr.y x15, (x12) without C"
.4byte 0xf44786fb # ytagr x13, x15, load reserved filters the tag
.assert rd_wdata == 0x0 "ytagr x13, x15, load reserved filters the tag"
.4byte 0x18b6387b # sc.y x16, x11, (x12) without C succeeds
.assert rd_wdata == 0x0 "sc.y x16, x11, (x12) without C succeeds"
.4byte 0x000417fb # ly x15, 0(x8)
.assert rd_wdata == 0x8000005d "ly x15, 0(x8)"
.4byte 0xf44786fb # ytagr x13, x15, store conditional without C clears the memory tag
.assert rd_wdata == 0x0 "ytagr x13, x15, store conditional without C clears the memory tag"
.4byte 0x00a4207b # sy x10, 0(x8)
.4byte 0x08b637fb # amoswap.y x15, x11, (x12) without C
.assert rd_wdata == 0x8000003b "amoswap.y x15, x11, (x12) without C"
.4byte 0xf44786fb # ytagr x13, x15, swap without C returns untagged data
.assert rd_wdata == 0x0 "ytagr x13, x15, swap without C returns untagged data"
.4byte 0x000417fb # ly x15, 0(x8)
.assert rd_wdata == 0x8000005d "ly x15, 0(x8)"
.4byte 0xf44786fb # ytagr x13, x15, swap without C stores untagged data
.assert rd_wdata == 0x0 "ytagr x13, x15, swap without C stores untagged data"
.4byte 0x00a4207b # sy x10, 0(x8)
.4byte 0x00600193 # addi x3, x0, 6, mask LM and LG
.4byte 0x2634067b # ypermc x12, x8, x3
.4byte 0x100637fb # lr.y x15, (x12) without LM or LG
.assert rd_wdata == 0x8000003b "lr.y x15, (x12) without LM or LG"
.4byte 0xf44786fb # ytagr x13, x15, tag remains set when LM and LG are clear
.assert rd_wdata == 0x1 "ytagr x13, x15, tag remains set when LM and LG are clear"
.4byte 0xf41786fb # ypermr x13, x15, LR restricts W, LM, LG, SL and G
.assert rd_wdata == 0xffffe0 "ypermr x13, x15, LR restricts W, LM, LG, SL and G"
.4byte 0x08b637fb # amoswap.y x15, x11, (x12) without LM or LG
.assert rd_wdata == 0x8000003b "amoswap.y x15, x11, (x12) without LM or LG"
.4byte 0xf44786fb # ytagr x13, x15, tag remains set in the swap result
.assert rd_wdata == 0x1 "ytagr x13, x15, tag remains set in the swap result"
.4byte 0xf41786fb # ypermr x13, x15, swap restricts W, LM, LG, SL and G
.assert rd_wdata == 0xffffe0 "ypermr x13, x15, swap restricts W, LM, LG, SL and G"
.4byte 0x000417fb # ly x15, 0(x8)
.assert rd_wdata == 0x8000005d "ly x15, 0(x8)"
.4byte 0xf41786fb # ypermr x13, x15, the stored capability retains all permissions
.assert rd_wdata == 0xffffff "ypermr x13, x15, the stored capability retains all permissions"
