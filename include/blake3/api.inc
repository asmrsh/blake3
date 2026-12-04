# SysV ABI. All standard caller-saved registers may be clobbered.
.ifndef BLAKE3_API_INC
.equ BLAKE3_API_INC, 1

.equ BLAKE3_OUT_LEN, 32
.equ BLAKE3_KEY_LEN, 32

.extern blake3_hash               # in: rdi, rsi, rdx | clobber: rax, rcx, rdx, rsi, rdi, r8, r9, r10, r11, xmm0-xmm15 | ret: void
.extern blake3_keyed              # in: rdi, rsi, rdx, rcx | clobber: rax, rcx, rdx, rsi, rdi, r8, r9, r10, r11, xmm0-xmm15 | ret: void
.extern blake3_xof                # in: rdi, rsi, rdx, rcx | clobber: rax, rcx, rdx, rsi, rdi, r8, r9, r10, r11, xmm0-xmm15 | ret: void

.endif
