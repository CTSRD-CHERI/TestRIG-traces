# The Sail profile preserves software-written bits in the supervisor cause CSR.
.4byte 0x400040b7 # lui x1, 0x40004
.4byte 0x00109093 # slli x1, x1, 1
.4byte 0x14209073 # csrw scause, x1
.4byte 0x14202a73 # csrr x20, scause
.assert rd_wdata == 0x80008000 "scause preserves a software-written cause above bit 5"
