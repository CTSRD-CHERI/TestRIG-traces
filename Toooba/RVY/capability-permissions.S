# Toooba RVY implementation: de4b8c58
# Check pointer mode, sentry tags, and RV64Y permission dependencies.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0x00100193 # addi x3, x0, 1
.4byte 0x5630827b # ymodew x4, x1, x3
.4byte 0xf462017b # ymoder x2, x4
.assert rd_wdata == 0x1 "ymoder x2, x4"
.4byte 0x2e4002fb # yseale x5, x4
.4byte 0xf452817b # ytyper x2, x5
.assert rd_wdata == 0x1 "ytyper x2, x5"
.4byte 0xf442817b # ytagr x2, x5
.assert rd_wdata == 0x1 "ytagr x2, x5"
.4byte 0x2602837b # ypermc x6, x5, x0
.4byte 0xf443017b # ytagr x2, x6 after clearing no permissions
.assert rd_wdata == 0x1 "ytagr x2, x6 after clearing no permissions"
.4byte 0x01000193 # addi x3, x0, 16
.4byte 0x2632837b # ypermc x6, x5, x3
.4byte 0xf443017b # ytagr x2, x6 after clearing G
.assert rd_wdata == 0x1 "ytagr x2, x6 after clearing G"
.4byte 0xf413017b # ypermr x2, x6 after clearing G
.assert rd_wdata == 0xffffef "ypermr x2, x6 after clearing G"
.4byte 0x00100193 # addi x3, x0, 1
.4byte 0x2632837b # ypermc x6, x5, x3
.4byte 0xf443017b # ytagr x2, x6 after clearing W
.assert rd_wdata == 0x0 "ytagr x2, x6 after clearing W"
.4byte 0xf413017b # ypermr x2, x6 after clearing W and dependent SL
.assert rd_wdata == 0xfffff6 "ypermr x2, x6 after clearing W and dependent SL"
.4byte 0x5602837b # ymodew x6, x5, x0 on a sentry
.4byte 0xf443017b # ytagr x2, x6 after changing a sentry mode
.assert rd_wdata == 0x0 "ytagr x2, x6 after changing a sentry mode"
.4byte 0xf463017b # ymoder x2, x6 retains the sentry mode
.assert rd_wdata == 0x1 "ymoder x2, x6 retains the sentry mode"
.4byte 0x08500193 # addi x3, x0, 0x85
.4byte 0x02d19193 # slli x3, x3, 45
.4byte 0x0230027b # yhiw x4, x0, x3, set SL + R + C without W
.4byte 0xf412017b # ypermr x2, x4 reports null permissions for malformed metadata
.assert rd_wdata == 0xf8fc00 "ypermr x2, x4 reports null permissions for malformed metadata"
