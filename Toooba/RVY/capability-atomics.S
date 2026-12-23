# Toooba RVY implementation: 3bf5ad3a and 3a277ba3
# Check successful and failed store-conditionals, capability swap, and integer-mode authority.
.4byte 0x00001497 # auipc x9, 1, form an integer address
.4byte 0x5600007b # ymodesw.y
.4byte 0x00000097 # auipcc x1, 0
.4byte 0x1690847b # yaddrw x8, x1, x9, form tagged authority
.4byte 0x0330c57b # yaddi x10, x1, 0x33
.4byte 0x0550c5fb # yaddi x11, x1, 0x55
.4byte 0x00a4207b # sy x10, 0(x8)
.4byte 0x140437fb # lr.y.aq x15, (x8)
.assert rd_wdata == 0x8000003b "lr.y.aq x15, (x8)"
.4byte 0xf44786fb # ytagr x13, x15, load reserved retains the tag
.assert rd_wdata == 0x1 "ytagr x13, x15, load reserved retains the tag"
.4byte 0x1ab4387b # sc.y.rl x16, x11, (x8) succeeds
.assert rd_wdata == 0x0 "sc.y.rl x16, x11, (x8) succeeds"
.4byte 0x18a4387b # sc.y x16, x10, (x8) fails after the reservation is consumed
.assert rd_wdata == 0x1 "sc.y x16, x10, (x8) fails after the reservation is consumed"
.4byte 0x000417fb # ly x15, 0(x8)
.assert rd_wdata == 0x8000005d "ly x15, 0(x8)"
.4byte 0xf44786fb # ytagr x13, x15, store conditional writes the tagged value
.assert rd_wdata == 0x1 "ytagr x13, x15, store conditional writes the tagged value"
.4byte 0x0ea437fb # amoswap.y.aqrl x15, x10, (x8)
.assert rd_wdata == 0x8000005d "amoswap.y.aqrl x15, x10, (x8)"
.4byte 0xf44786fb # ytagr x13, x15, swap returns the old tag
.assert rd_wdata == 0x1 "ytagr x13, x15, swap returns the old tag"
.4byte 0x000417fb # ly x15, 0(x8)
.assert rd_wdata == 0x8000003b "ly x15, 0(x8)"
.4byte 0xf44786fb # ytagr x13, x15, swap writes the replacement tag
.assert rd_wdata == 0x1 "ytagr x13, x15, swap writes the replacement tag"
.4byte 0x0804467b # yaddi x12, x8, 128, use a distinct reservation line
.4byte 0x100437fb # lr.y x15, (x8)
.assert rd_wdata == 0x8000003b "lr.y x15, (x8)"
.4byte 0x18b6387b # sc.y x16, x11, (x12) fails at a different address
.assert rd_wdata == 0x1 "sc.y x16, x11, (x12) fails at a different address"
.4byte 0x18b4387b # sc.y x16, x11, (x8) fails after the failed SC consumed the reservation
.assert rd_wdata == 0x1 "sc.y x16, x11, (x8) fails after the failed SC consumed the reservation"
.4byte 0x0104467b # yaddi x12, x8, 16, use an adjacent capability slot
.4byte 0x100437fb # lr.y x15, (x8)
.assert rd_wdata == 0x8000003b "reserve the original slot"
.4byte 0x18b6387b # sc.y x16, x11, (x12)
.assert rd_wdata == 1 "store conditional to an adjacent slot in the same line fails"
.4byte 0x18b4387b # sc.y x16, x11, (x8)
.assert rd_wdata == 1 "failed store conditional consumed the reservation"
.4byte 0x5610007b # ymodesw.i
.4byte 0x1004b7fb # lr.y x15, (x9) via DDC
.assert rd_wdata == 0x8000003b "lr.y x15, (x9) via DDC"
.4byte 0x18b4b87b # sc.y x16, x11, (x9) via DDC succeeds
.assert rd_wdata == 0x0 "sc.y x16, x11, (x9) via DDC succeeds"
.4byte 0x000497fb # ly x15, 0(x9)
.assert rd_wdata == 0x8000005d "ly x15, 0(x9)"
.4byte 0xf44786fb # ytagr x13, x15, DDC permits the store conditional to propagate the tag
.assert rd_wdata == 0x1 "ytagr x13, x15, DDC permits the store conditional to propagate the tag"
