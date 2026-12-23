# Toooba RVY implementation: 2d53cd2d
# Compare tags and payloads, then check permission and bounds containment.
.4byte 0x5600007b # ymodesw.y
.4byte 0x00001497 # auipcc x9, 4096
.4byte 0x1694847b # yaddrw x8, x9, x9
.4byte 0xe804557b # ybndswi x10, x8, 128
.4byte 0x010545fb # yaddi x11, x10, 16
.4byte 0xe205d67b # ybndswi x12, x11, 32
.4byte 0xf47602fb # yhir x5, x12
.4byte 0x025606fb # yhiw x13, x12, x5
.4byte 0x2ec0077b # yseale x14, x0, x12
.4byte 0xf477037b # yhir x6, x14
.4byte 0x026707fb # yhiw x15, x14, x6
.4byte 0x01000393 # addi x7, x0, 16
.4byte 0x267608fb # ypermc x17, x12, x7
.4byte 0x04000393 # addi x7, x0, 64
.4byte 0x2676097b # ypermc x18, x12, x7
.4byte 0x0cc6087b # yeq x16, x12, x12
.assert rd_wdata == 0x1 "yeq x16, x12, x12"
.4byte 0x0cd6087b # yeq x16, x12, x13
.assert rd_wdata == 0x0 "same payload with different tags"
.4byte 0x0ce6087b # yeq x16, x12, x14
.assert rd_wdata == 0x0 "same capability with different seal bits"
.4byte 0x0cb5087b # yeq x16, x10, x11
.assert rd_wdata == 0x0 "same bounds and permissions with different addresses"
.4byte 0x0cd6887b # yeq x16, x13, x13
.assert rd_wdata == 0x1 "yeq x16, x13, x13"
.4byte 0x1cc5087b # yss x16, x10, x12
.assert rd_wdata == 0x1 "narrower bounds with a different cursor"
.4byte 0x1cb5087b # yss x16, x10, x11
.assert rd_wdata == 0x1 "cursor difference alone permits subset"
.4byte 0x1ca6087b # yss x16, x12, x10
.assert rd_wdata == 0x0 "wider bounds"
.4byte 0x1cd6087b # yss x16, x12, x13
.assert rd_wdata == 0x0 "different tags"
.4byte 0x1cf6887b # yss x16, x13, x15
.assert rd_wdata == 0x1 "equal clear tags and different seal bits"
.4byte 0x1d16087b # yss x16, x12, x17
.assert rd_wdata == 0x1 "lower capability level"
.4byte 0x1cc8887b # yss x16, x17, x12
.assert rd_wdata == 0x0 "higher capability level"
.4byte 0x1d26087b # yss x16, x12, x18
.assert rd_wdata == 0x1 "fewer software permissions"
.4byte 0x1cc9087b # yss x16, x18, x12
.assert rd_wdata == 0x0 "more software permissions"
.4byte 0x00100393 # addi x7, x0, 1
.4byte 0x267609fb # ypermc x19, x12, x7
.4byte 0x1d36087b # yss x16, x12, x19
.assert rd_wdata == 0x1 "fewer architectural permissions"
.4byte 0x1cc9887b # yss x16, x19, x12
.assert rd_wdata == 0x0 "more architectural permissions"
.4byte 0x567609fb # ymodew x19, x12, x7
.4byte 0x0d36087b # yeq x16, x12, x19
.assert rd_wdata == 0x0 "pointer mode is part of exact equality"
.4byte 0x1d36087b # yss x16, x12, x19
.assert rd_wdata == 0x1 "pointer mode does not affect subset"
.4byte 0x00100393 # addi x7, x0, 1
.4byte 0x01c39393 # slli x7, x7, 28
.4byte 0x0072e3b3 # or x7, x5, x7
.4byte 0x02760a7b # yhiw x20, x12, x7
.4byte 0x0d4a087b # yeq x16, x20, x20
.assert rd_wdata == 0x1 "identical malformed reserved bit"
.4byte 0x1d4a087b # yss x16, x20, x20
.assert rd_wdata == 0x0 "malformed reserved bit"
.4byte 0x08500393 # addi x7, x0, 133
.4byte 0x02d39393 # slli x7, x7, 45
.4byte 0x02760a7b # yhiw x20, x12, x7
.4byte 0x0d4a087b # yeq x16, x20, x20
.assert rd_wdata == 0x1 "identical malformed permission encoding"
.4byte 0x1d4a087b # yss x16, x20, x20
.assert rd_wdata == 0x0 "malformed permission encoding"
.4byte 0x00700393 # addi x7, x0, 7
.4byte 0x00e39393 # slli x7, x7, 14
.4byte 0x0073e393 # ori x7, x7, 7
.4byte 0x02760a7b # yhiw x20, x12, x7
.4byte 0x0d4a087b # yeq x16, x20, x20
.assert rd_wdata == 0x1 "identical malformed bounds encoding"
.4byte 0x1d4a087b # yss x16, x20, x20
.assert rd_wdata == 0x0 "malformed bounds encoding"
