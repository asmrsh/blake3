# SysV ABI. All standard caller-saved registers may be clobbered.
.ifndef BLAKE3_API_INC
.equ BLAKE3_API_INC, 1

.extern blake3_hash              # in: rdi, rsi, rdx | ret: void
.extern blake3_keyed             # in: rdi, rsi, rdx, rcx | ret: void
.extern blake3_xof               # in: rdi, rsi, rdx, rcx | ret: void

.endif
