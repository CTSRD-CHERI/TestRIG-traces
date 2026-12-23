# Toooba RVY implementation: ec9c1a6c
# Check that capability memory permissions filter tags and permissions independently.
.4byte 0x00001497 # auipc x9, 1, integer address of a data slot
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0x1690847b # yaddrw x8, x1, x9, tagged authority for the data slot
.4byte 0x0330c57b # yaddi x10, x1, 0x33, make a distinct tagged value
.4byte 0x00a4207b # sy x10, 0(x8)
.4byte 0x02000193 # addi x3, x0, 32, mask C
.4byte 0x2634067b # ypermc x12, x8, x3, clear C in authority
.4byte 0x000615fb # ly x11, 0(x12), C missing from authority
.assert rd_wdata == 0x8000003b "ly x11, 0(x12), C missing from authority"
.4byte 0xf44586fb # ytagr x13, x11, load without C clears the tag
.assert rd_wdata == 0x0 "ytagr x13, x11, load without C clears the tag"
.4byte 0xf47586fb # yhir x13, x11, untagged load preserves the raw metadata
.assert rd_wdata == 0xf01fe80000000000 "yhir x13, x11, untagged load preserves the raw metadata"
.4byte 0x00a6287b # sy x10, 16(x12), C missing from authority
.4byte 0x010415fb # ly x11, 16(x8), using full authority
.assert rd_wdata == 0x8000003b "ly x11, 16(x8), using full authority"
.4byte 0xf44586fb # ytagr x13, x11, store without C clears the memory tag
.assert rd_wdata == 0x0 "ytagr x13, x11, store without C clears the memory tag"
.4byte 0x00600193 # addi x3, x0, 6, mask LM and LG
.4byte 0x2634067b # ypermc x12, x8, x3
.4byte 0x000615fb # ly x11, 0(x12), using authority without LM or LG
.assert rd_wdata == 0x8000003b "ly x11, 0(x12), using authority without LM or LG"
.4byte 0xf44586fb # ytagr x13, x11, LM and LG restriction keeps the tag
.assert rd_wdata == 0x1 "ytagr x13, x11, LM and LG restriction keeps the tag"
.4byte 0xf41586fb # ypermr x13, x11, reported W, LM, LG, SL and G are clear
.assert rd_wdata == 0xffffe0 "ypermr x13, x11, reported W, LM, LG, SL and G are clear"
.4byte 0x01000193 # addi x3, x0, 16, mask G
.4byte 0x2635077b # ypermc x14, x10, x3, clear capability level
.4byte 0x00800193 # addi x3, x0, 8, mask SL
.4byte 0x2634067b # ypermc x12, x8, x3, clear store level in authority
.4byte 0x02e6207b # sy x14, 32(x12), level zero and SL missing
.4byte 0x020415fb # ly x11, 32(x8), using full authority
.assert rd_wdata == 0x8000003b "ly x11, 32(x8), using full authority"
.4byte 0xf44586fb # ytagr x13, x11, store of a local capability without SL clears the memory tag
.assert rd_wdata == 0x0 "ytagr x13, x11, store of a local capability without SL clears the memory tag"
