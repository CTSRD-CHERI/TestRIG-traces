# Toooba RVY implementation: ec9c1a6c
# Capability accesses require natural alignment, and x0 is reserved in CapPtrMode.
.4byte 0x00001497 # auipc x9, 1
.4byte 0x001495fb # ly x11, 1(x9)
.assert trap == 1 "misaligned capability load traps"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 5 "misaligned capability load reports a load access fault"
.4byte 0x0004a0fb # sy x0, 1(x9)
.assert trap == 1 "misaligned capability store traps"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 7 "misaligned capability store reports a store access fault"
.4byte 0x5600007b # ymodesw.y
.4byte 0x000015fb # ly x11, 0(x0)
.assert trap == 1 "capability-mode x0 base is reserved"
.4byte 0x342022f3 # csrrs x5, mcause, x0
.assert rd_wdata == 2 "reserved x0 base reports illegal instruction"
