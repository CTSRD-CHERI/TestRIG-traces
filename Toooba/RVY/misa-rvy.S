# Toooba RVY implementation: f311fced
# RVY is hardwired on in misa and the Toooba comparison profile disables B.
.4byte 0x301990f3 # csrrw x1, misa, x19
.assert rd_wdata == 0x800000000114112d "misa reports the standard Toooba RV64Y extensions"
.4byte 0x30102173 # csrrs x2, misa, x0
.assert rd_wdata == 0x800000000114112d "misa is read-only"
