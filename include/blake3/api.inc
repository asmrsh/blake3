# SysV ABI. All standard caller-saved registers may be clobbered.
.ifndef ASMR_BLAKE3_API_INC
.equ ASMR_BLAKE3_API_INC, 1

.equ BLAKE3_OUT_LEN, 32
.equ BLAKE3_KEY_LEN, 32

# rdi=input, rsi=input length, rdx=32-byte digest output.
.extern blake3_hash                 # in: rdi, rsi, rdx | clobber: rax, rcx, rdx, rsi, rdi, r8, r9, r10, r11, xmm0-xmm15 | ret: void

# rdi=input, rsi=input length, rdx=32-byte key, rcx=32-byte digest output.
.extern blake3_keyed_hash           # in: rdi, rsi, rdx, rcx | clobber: rax, rcx, rdx, rsi, rdi, r8, r9, r10, r11, xmm0-xmm15 | ret: void

# rdi=input, rsi=input length, rdx=output, rcx=output length.
.extern blake3_hash_xof             # in: rdi, rsi, rdx, rcx | clobber: rax, rcx, rdx, rsi, rdi, r8, r9, r10, r11, xmm0-xmm15 | ret: void

.endif
