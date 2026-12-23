# Toooba RVY implementation: 2d53cd2d
# Rebuild and unseal capabilities while preserving the template payload.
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
.4byte 0x1ed50a7b # ybld x20, x10, x13
.4byte 0x0cca087b # yeq x16, x20, x12
.assert rd_wdata == 0x1 "build restores the tag from unsealed authority"
.4byte 0x1ef50a7b # ybld x20, x10, x15
.4byte 0x0cea087b # yeq x16, x20, x14
.assert rd_wdata == 0x1 "build preserves the template seal and sets its tag"
.4byte 0x1ed70a7b # ybld x20, x14, x13
.4byte 0x0cda087b # yeq x16, x20, x13
.assert rd_wdata == 0x1 "build rejects sealed authority and preserves payload"
.4byte 0x1ec68a7b # ybld x20, x13, x12
.4byte 0x0cda087b # yeq x16, x20, x13
.assert rd_wdata == 0x1 "build rejects untagged authority"
.4byte 0x1ea60a7b # ybld x20, x12, x10
.4byte 0xf44a087b # ytagr x16, x20
.assert rd_wdata == 0x0 "build rejects wider bounds"
.4byte 0x1ec88a7b # ybld x20, x17, x12
.4byte 0xf44a087b # ytagr x16, x20
.assert rd_wdata == 0x0 "build rejects higher capability level"
.4byte 0x1ec90a7b # ybld x20, x18, x12
.4byte 0xf44a087b # ytagr x16, x20
.assert rd_wdata == 0x0 "build rejects more permissions"
.4byte 0x00100393 # addi x7, x0, 1
.4byte 0x01c39393 # slli x7, x7, 28
.4byte 0x0072e3b3 # or x7, x5, x7
.4byte 0x02760afb # yhiw x21, x12, x7
.4byte 0x1f550a7b # ybld x20, x10, x21
.4byte 0x0d5a087b # yeq x16, x20, x21
.assert rd_wdata == 0x1 "build preserves malformed reserved bit with a clear tag"
.4byte 0x08500393 # addi x7, x0, 133
.4byte 0x02d39393 # slli x7, x7, 45
.4byte 0x02760afb # yhiw x21, x12, x7
.4byte 0x1f550a7b # ybld x20, x10, x21
.4byte 0x0d5a087b # yeq x16, x20, x21
.assert rd_wdata == 0x1 "build preserves malformed permission encoding with a clear tag"
.4byte 0x00700393 # addi x7, x0, 7
.4byte 0x00e39393 # slli x7, x7, 14
.4byte 0x0073e393 # ori x7, x7, 7
.4byte 0x02760afb # yhiw x21, x12, x7
.4byte 0x1f550a7b # ybld x20, x10, x21
.4byte 0x0d5a087b # yeq x16, x20, x21
.assert rd_wdata == 0x1 "build preserves malformed bounds encoding with a clear tag"
.4byte 0x0ee50a7b # yunseals x20, x10, x14
.4byte 0x0cca087b # yeq x16, x20, x12
.assert rd_wdata == 0x1 "unseal reconstructs from superset authority"
.4byte 0x0ec60a7b # yunseals x20, x12, x12
.4byte 0x0cda087b # yeq x16, x20, x13
.assert rd_wdata == 0x1 "unseal requires a sealed template"
.4byte 0x0ef50a7b # yunseals x20, x10, x15
.4byte 0x0cda087b # yeq x16, x20, x13
.assert rd_wdata == 0x1 "unseal clears the seal bit even for an untagged template"
.4byte 0x0ee70a7b # yunseals x20, x14, x14
.4byte 0x0cda087b # yeq x16, x20, x13
.assert rd_wdata == 0x1 "unseal rejects sealed authority"
.4byte 0x0ee68a7b # yunseals x20, x13, x14
.4byte 0x0cda087b # yeq x16, x20, x13
.assert rd_wdata == 0x1 "unseal rejects untagged authority"
.4byte 0x0ee88a7b # yunseals x20, x17, x14
.4byte 0x0cda087b # yeq x16, x20, x13
.assert rd_wdata == 0x1 "unseal rejects higher capability level"
.4byte 0x0ee90a7b # yunseals x20, x18, x14
.4byte 0x0cda087b # yeq x16, x20, x13
.assert rd_wdata == 0x1 "unseal rejects more permissions"
.4byte 0x2ea00afb # yseale x21, x0, x10
.4byte 0x0f560a7b # yunseals x20, x12, x21
.4byte 0xf44a087b # ytagr x16, x20
.assert rd_wdata == 0x0 "unseal rejects wider bounds"
.4byte 0xf45a087b # ytyper x16, x20
.assert rd_wdata == 0x0 "failed unseal clears the seal"
