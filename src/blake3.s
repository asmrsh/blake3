# Generated from reference/ with tools/export.sh.
# The reference toolchain and upstream commits are recorded in README.md and Cargo.lock.
# SPDX-FileCopyrightText: 2026 LIghtJUNction (assembly adaptation)
# One scalar half of a BLAKE3 G mix.
.macro b3_mix_half word, a, b, c, d, d_rot, b_rot
    addl \word, \a
    addl \b, \a
    xorl \a, \d
    roll $\d_rot, \d
    addl \d, \c
    xorl \c, \b
    roll $\b_rot, \b
.endm

# One add and XOR-rotate step, including mixes with interleaved spills.
.macro b3_add_xor_rol word, sum, state, count
    addl \word, \sum
    xorl \sum, \state
    roll $\count, \state
.endm

    .att_syntax
    .file	"blake3_reference.e696fb1c2563b0f7-cgu.0"
    .section	.text.blake3_hash,"ax",@progbits
    .globl	blake3_hash
    .p2align	4
    .type	blake3_hash,@function
blake3_hash:
.Lfunc_begin0:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
    pushq	%rbx
    andq	$-64, %rsp
    subq	$256, %rsp
    .cfi_offset %rbx, -24
    movq	%rdx, %rbx
    movq	%rsi, %rdx
    movq	%rdi, %rsi
    leaq	.Lanon.84a8b36a19b57ca034c37106ddfd02a6.21(%rip), %rcx
    leaq	64(%rsp), %rdi
    xorl	%r8d, %r8d
    callq	_RINvCs20BMoXMH99Z_6blake316hash_all_at_onceNtNtB2_4join10SerialJoinEB2_
    movaps	128(%rsp), %xmm0
    movaps	144(%rsp), %xmm1
    movaps	%xmm1, 48(%rsp)
    movaps	%xmm0, 32(%rsp)
    movzbl	168(%rsp), %ecx
    movzbl	169(%rsp), %eax
    orb	$8, %al
    movzbl	170(%rsp), %edx
    leal	-2(%rdx), %esi
    cmpl	$2, %esi
    jae	.LBB0_1
    movzbl	%cl, %edx
    movzbl	%al, %r8d
    leaq	32(%rsp), %rdi
    leaq	64(%rsp), %rsi
    xorl	%ecx, %ecx
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    jmp	.LBB0_5
.LBB0_1:
    testl	%edx, %edx
    jne	.LBB0_3
    movzbl	%cl, %edx
    movzbl	%al, %r8d
    leaq	32(%rsp), %rdi
    leaq	64(%rsp), %rsi
    xorl	%ecx, %ecx
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    jmp	.LBB0_5
.LBB0_3:
    movzbl	%cl, %edx
    movzbl	%al, %r8d
    leaq	32(%rsp), %rdi
    leaq	64(%rsp), %rsi
    xorl	%ecx, %ecx
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
.LBB0_5:
    movaps	32(%rsp), %xmm0
    movaps	48(%rsp), %xmm1
    movups	%xmm0, (%rbx)
    movups	%xmm1, 16(%rbx)
    leaq	-8(%rbp), %rsp
    popq	%rbx
    popq	%rbp
    .cfi_def_cfa %rsp, 8
    retq
.Lfunc_end0:
    .size	blake3_hash, .Lfunc_end0-blake3_hash
    .cfi_endproc

    .section	.text.blake3_keyed,"ax",@progbits
    .globl	blake3_keyed
    .p2align	4
    .type	blake3_keyed,@function
blake3_keyed:
.Lfunc_begin1:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
    pushq	%rbx
    andq	$-64, %rsp
    subq	$256, %rsp
    .cfi_offset %rbx, -24
    movq	%rcx, %rbx
    movq	%rsi, %rax
    movq	%rdi, %rsi
    movups	(%rdx), %xmm0
    movaps	%xmm0, 32(%rsp)
    movups	16(%rdx), %xmm0
    movaps	%xmm0, 48(%rsp)
    leaq	64(%rsp), %rdi
    leaq	32(%rsp), %rcx
    movq	%rax, %rdx
    movl	$16, %r8d
    callq	_RINvCs20BMoXMH99Z_6blake316hash_all_at_onceNtNtB2_4join10SerialJoinEB2_
    movaps	128(%rsp), %xmm0
    movaps	144(%rsp), %xmm1
    movaps	%xmm1, 16(%rsp)
    movaps	%xmm0, (%rsp)
    movzbl	168(%rsp), %ecx
    movzbl	169(%rsp), %eax
    orb	$8, %al
    movzbl	170(%rsp), %edx
    leal	-2(%rdx), %esi
    cmpl	$2, %esi
    jae	.LBB1_1
    movzbl	%cl, %edx
    movzbl	%al, %r8d
    movq	%rsp, %rdi
    leaq	64(%rsp), %rsi
    xorl	%ecx, %ecx
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    jmp	.LBB1_5
.LBB1_1:
    testl	%edx, %edx
    jne	.LBB1_3
    movzbl	%cl, %edx
    movzbl	%al, %r8d
    movq	%rsp, %rdi
    leaq	64(%rsp), %rsi
    xorl	%ecx, %ecx
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    jmp	.LBB1_5
.LBB1_3:
    movzbl	%cl, %edx
    movzbl	%al, %r8d
    movq	%rsp, %rdi
    leaq	64(%rsp), %rsi
    xorl	%ecx, %ecx
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
.LBB1_5:
    movaps	(%rsp), %xmm0
    movaps	16(%rsp), %xmm1
    movups	%xmm0, (%rbx)
    movups	%xmm1, 16(%rbx)
    leaq	-8(%rbp), %rsp
    popq	%rbx
    popq	%rbp
    .cfi_def_cfa %rsp, 8
    retq
.Lfunc_end1:
    .size	blake3_keyed, .Lfunc_end1-blake3_keyed
    .cfi_endproc

    .section	.text.blake3_xof,"ax",@progbits
    .globl	blake3_xof
    .p2align	4
    .type	blake3_xof,@function
blake3_xof:
.Lfunc_begin2:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    andq	$-64, %rsp
    subq	$2624, %rsp
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	%rcx, 520(%rsp)
    movq	%rdx, 536(%rsp)
    movq	%rsi, %r13
    movq	%rdi, %r12
    movzbl	_RNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx27STORAGE.0(%rip), %eax
    movb	$3, %bl
    cmpb	$1, %al
    je	.LBB2_7
    movzbl	%al, %eax
    cmpl	$255, %eax
    je	.LBB2_2
.LBB2_3:
    movzbl	_RNvNtNvNtCs20BMoXMH99Z_6blake38platform14sse41_detected9has_sse417STORAGE.0(%rip), %eax
    cmpb	$-1, %al
    je	.LBB2_4
    cmpb	$1, %al
    sete	%bl
.LBB2_6:
    incb	%bl
.LBB2_7:
    xorps	%xmm2, %xmm2
    movaps	%xmm2, 304(%rsp)
    movaps	%xmm2, 288(%rsp)
    movaps	%xmm2, 272(%rsp)
    movaps	%xmm2, 256(%rsp)
    movups	.Lanon.84a8b36a19b57ca034c37106ddfd02a6.21(%rip), %xmm0
    movaps	%xmm0, 320(%rsp)
    movups	.Lanon.84a8b36a19b57ca034c37106ddfd02a6.21+16(%rip), %xmm1
    movaps	%xmm1, 336(%rsp)
    movaps	%xmm0, 704(%rsp)
    movaps	%xmm1, 720(%rsp)
    movaps	%xmm2, 576(%rsp)
    movaps	%xmm2, 592(%rsp)
    movaps	%xmm2, 608(%rsp)
    movaps	%xmm2, 624(%rsp)
    movaps	%xmm0, 640(%rsp)
    movaps	%xmm1, 656(%rsp)
    movl	$0, 679(%rsp)
    movq	$0, 672(%rsp)
    movb	%bl, 683(%rsp)
    movq	$0, 736(%rsp)
    movl	$0, 744(%rsp)
    leaq	748(%rsp), %rax
    movq	%rax, 56(%rsp)
    cmpq	$1025, %r13
    jb	.LBB2_8
    xorl	%ebx, %ebx
    leaq	576(%rsp), %r14
    .p2align	4
.LBB2_15:
    movq	%r13, %rax
    shrq	%rax
    movl	$127, %ecx
    bsrq	%rax, %rcx
    xorl	$63, %ecx
    negb	%cl
    movl	$1, %eax
    shlq	%cl, %rax
    movq	%rbx, %rcx
    shlq	$10, %rcx
    .p2align	4
.LBB2_16:
    movq	%rax, %r15
    leaq	-1(%rax), %rdx
    shrq	%rax
    testq	%rcx, %rdx
    jne	.LBB2_16
    cmpq	$1025, %r15
    jae	.LBB2_18
    movzwl	682(%rsp), %eax
    leaq	704(%rsp), %rcx
    movaps	(%rcx), %xmm0
    movaps	16(%rcx), %xmm1
    leaq	288(%rsp), %r14
    movaps	%xmm0, 32(%r14)
    movaps	%xmm1, 48(%r14)
    xorps	%xmm0, %xmm0
    movaps	%xmm0, 304(%rsp)
    movaps	%xmm0, 288(%rsp)
    movaps	%xmm0, 256(%rsp)
    movaps	%xmm0, 272(%rsp)
    movq	%rbx, 352(%rsp)
    movw	$0, 360(%rsp)
    movw	%ax, 362(%rsp)
    leaq	256(%rsp), %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    callq	_RNvMsc_Cs20BMoXMH99Z_6blake3NtB5_10ChunkState6update
    cmpb	$0, 361(%rsp)
    sete	%al
    orb	362(%rsp), %al
    orb	$2, %al
    movaps	32(%r14), %xmm0
    movaps	48(%r14), %xmm1
    leaq	128(%rsp), %rcx
    movaps	%xmm1, 16(%rcx)
    movaps	%xmm0, (%rcx)
    movaps	272(%rsp), %xmm0
    movaps	288(%rsp), %xmm1
    movaps	304(%rsp), %xmm2
    movaps	%xmm0, 80(%rsp)
    movaps	256(%rsp), %xmm0
    movaps	%xmm0, 64(%rsp)
    movaps	%xmm1, 96(%rsp)
    movaps	%xmm2, 112(%rsp)
    movzbl	360(%rsp), %edx
    movq	352(%rsp), %rcx
    movzbl	363(%rsp), %esi
    movb	%dl, 168(%rsp)
    movq	%rcx, 160(%rsp)
    movb	%al, 169(%rsp)
    movb	%sil, 170(%rsp)
    movaps	32(%r14), %xmm0
    movaps	48(%r14), %xmm1
    movaps	%xmm1, 560(%rsp)
    movaps	%xmm0, 544(%rsp)
    leal	-2(%rsi), %edi
    movzbl	%dl, %edx
    movzbl	%al, %r8d
    cmpl	$2, %edi
    jae	.LBB2_23
    leaq	544(%rsp), %rdi
    leaq	64(%rsp), %rsi
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    jmp	.LBB2_27
    .p2align	4
.LBB2_18:
    cmpq	%r15, %r13
    jb	.LBB2_62
    movzbl	682(%rsp), %r9d
    movzbl	683(%rsp), %eax
    movl	%eax, (%rsp)
    leaq	256(%rsp), %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    leaq	704(%rsp), %rcx
    movq	%rbx, %r8
    callq	_RINvCs20BMoXMH99Z_6blake331compress_subtree_to_parent_nodeNtNtB2_4join10SerialJoinEB2_
    movq	672(%rsp), %rsi
    movq	%r14, %rdi
    callq	_RNvMsf_Cs20BMoXMH99Z_6blake3NtB5_6Hasher14merge_cv_stack
    movl	744(%rsp), %eax
    cmpq	$55, %rax
    jae	.LBB2_61
    movq	%rax, %rcx
    shlq	$5, %rcx
    movups	256(%rsp), %xmm0
    movups	272(%rsp), %xmm1
    leaq	748(%rsp), %rbx
    movups	%xmm1, 16(%rbx,%rcx)
    movups	%xmm0, (%rbx,%rcx)
    incl	%eax
    movl	%eax, 744(%rsp)
    movq	%r15, %rsi
    shrq	$11, %rsi
    addq	672(%rsp), %rsi
    movq	%r14, %rdi
    callq	_RNvMsf_Cs20BMoXMH99Z_6blake3NtB5_6Hasher14merge_cv_stack
    movl	744(%rsp), %eax
    cmpq	$55, %rax
    jae	.LBB2_61
    movq	%rax, %rcx
    shlq	$5, %rcx
    leaq	288(%rsp), %rdx
    movups	(%rdx), %xmm0
    movups	16(%rdx), %xmm1
    movups	%xmm1, 16(%rbx,%rcx)
    movups	%xmm0, (%rbx,%rcx)
    jmp	.LBB2_29
    .p2align	4
.LBB2_23:
    leaq	544(%rsp), %rdi
    cmpl	$1, %esi
    jne	.LBB2_24
    leaq	64(%rsp), %rsi
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    jmp	.LBB2_27
.LBB2_24:
    leaq	64(%rsp), %rsi
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
.LBB2_27:
    movaps	544(%rsp), %xmm0
    movaps	%xmm0, 240(%rsp)
    movaps	560(%rsp), %xmm0
    movaps	%xmm0, 496(%rsp)
    leaq	576(%rsp), %rdi
    movq	%rbx, %rsi
    callq	_RNvMsf_Cs20BMoXMH99Z_6blake3NtB5_6Hasher14merge_cv_stack
    movl	744(%rsp), %eax
    cmpq	$55, %rax
    jae	.LBB2_61
    movq	%rax, %rcx
    shlq	$5, %rcx
    leaq	748(%rsp), %rdx
    movaps	240(%rsp), %xmm0
    movups	%xmm0, (%rdx,%rcx)
    movaps	496(%rsp), %xmm0
    movups	%xmm0, 16(%rdx,%rcx)
.LBB2_29:
    incl	%eax
    movl	%eax, 744(%rsp)
    leaq	576(%rsp), %r14
    movq	%r15, %rbx
    shrq	$10, %rbx
    addq	672(%rsp), %rbx
    movq	%rbx, 672(%rsp)
    movq	%r13, %rdx
    subq	%r15, %rdx
    jb	.LBB2_31
    addq	%r15, %r12
    movq	%rdx, %r13
    cmpq	$1024, %rdx
    ja	.LBB2_15
    testq	%rdx, %rdx
    je	.LBB2_11
.LBB2_10:
    leaq	576(%rsp), %rbx
    movq	%rbx, %rdi
    movq	%r12, %rsi
    callq	_RNvMsc_Cs20BMoXMH99Z_6blake3NtB5_10ChunkState6update
    movq	672(%rsp), %rsi
    movq	%rbx, %rdi
    callq	_RNvMsf_Cs20BMoXMH99Z_6blake3NtB5_6Hasher14merge_cv_stack
.LBB2_11:
    cmpq	$0, 736(%rsp)
    jne	.LBB2_60
    movl	744(%rsp), %esi
    testq	%rsi, %rsi
    je	.LBB2_13
    movzbl	680(%rsp), %eax
    movzbl	681(%rsp), %ecx
    movl	%eax, %edx
    orb	%cl, %dl
    je	.LBB2_33
    movzbl	682(%rsp), %r12d
    testb	%cl, %cl
    sete	%dil
    orb	%r12b, %dil
    orb	$2, %dil
    movaps	640(%rsp), %xmm0
    movaps	%xmm0, 320(%rsp)
    movaps	656(%rsp), %xmm1
    movaps	%xmm1, 336(%rsp)
    movq	672(%rsp), %rcx
    movzbl	683(%rsp), %edx
    movaps	576(%rsp), %xmm2
    movaps	592(%rsp), %xmm3
    movaps	608(%rsp), %xmm4
    movaps	624(%rsp), %xmm5
    movaps	%xmm2, 256(%rsp)
    movaps	%xmm3, 272(%rsp)
    movaps	%xmm4, 288(%rsp)
    movaps	%xmm5, 304(%rsp)
    movaps	%xmm2, 64(%rsp)
    movaps	%xmm1, 144(%rsp)
    movaps	%xmm0, 128(%rsp)
    movaps	%xmm5, 112(%rsp)
    movaps	%xmm4, 96(%rsp)
    movaps	%xmm3, 80(%rsp)
    movq	%rcx, 160(%rsp)
    movb	%al, 168(%rsp)
    movb	%dil, 169(%rsp)
    movb	%dl, 240(%rsp)
    movb	%dl, 170(%rsp)
    orb	$4, %r12b
    movq	%rsi, %r15
    leaq	-1(%r15), %rbx
    cmpq	%rsi, %rbx
    jae	.LBB2_59
.LBB2_37:
    movq	%rbx, %rdx
    shlq	$5, %rdx
    addq	%rdx, 56(%rsp)
    leaq	128(%rsp), %rdx
    movaps	(%rdx), %xmm0
    movaps	16(%rdx), %xmm1
    movaps	%xmm1, 272(%rsp)
    movaps	%xmm0, 256(%rsp)
    movzbl	240(%rsp), %edx
    leal	-2(%rdx), %r13d
    cmpl	$2, %r13d
    movq	%rdx, 496(%rsp)
    jae	.LBB2_38
    movzbl	%al, %edx
    movzbl	%dil, %r8d
    leaq	256(%rsp), %rdi
    leaq	64(%rsp), %rsi
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    jmp	.LBB2_41
.LBB2_8:
    movq	%r13, %rdx
    testq	%rdx, %rdx
    jne	.LBB2_10
    jmp	.LBB2_11
.LBB2_13:
    cmpb	$0, 681(%rsp)
    sete	%al
    orb	682(%rsp), %al
    orb	$2, %al
    movaps	640(%rsp), %xmm0
    movaps	%xmm0, 320(%rsp)
    movaps	656(%rsp), %xmm0
    movaps	%xmm0, 336(%rsp)
    movzbl	680(%rsp), %ecx
    movq	672(%rsp), %rdx
    movzbl	683(%rsp), %esi
    movaps	576(%rsp), %xmm0
    movaps	592(%rsp), %xmm1
    movaps	608(%rsp), %xmm2
    movaps	624(%rsp), %xmm3
    movaps	%xmm0, 256(%rsp)
    movaps	%xmm1, 272(%rsp)
    movaps	%xmm2, 288(%rsp)
    movaps	%xmm3, 304(%rsp)
    movb	%cl, 360(%rsp)
    movq	%rdx, 352(%rsp)
    movb	%al, 361(%rsp)
    movb	%sil, 362(%rsp)
    jmp	.LBB2_50
.LBB2_38:
    testl	%edx, %edx
    jne	.LBB2_39
    movzbl	%al, %edx
    movzbl	%dil, %r8d
    leaq	256(%rsp), %rdi
    leaq	64(%rsp), %rsi
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    jmp	.LBB2_41
.LBB2_33:
    leaq	-2(%rsi), %r15
    cmpq	$1, %rsi
    je	.LBB2_64
    movq	%r15, %rax
    shlq	$5, %rax
    movq	%rsi, %rcx
    shlq	$5, %rcx
    movzbl	682(%rsp), %edx
    movzbl	683(%rsp), %edi
    movups	748(%rsp,%rax), %xmm0
    movups	764(%rsp,%rax), %xmm1
    movaps	%xmm1, 80(%rsp)
    movaps	%xmm0, 64(%rsp)
    movups	716(%rsp,%rcx), %xmm2
    movups	732(%rsp,%rcx), %xmm3
    movaps	%xmm2, 96(%rsp)
    movaps	%xmm3, 112(%rsp)
    orb	$4, %dl
    leaq	704(%rsp), %rax
    movaps	(%rax), %xmm4
    movaps	%xmm4, 320(%rsp)
    movaps	16(%rax), %xmm4
    movaps	%xmm4, 336(%rsp)
    movaps	%xmm0, 256(%rsp)
    movaps	%xmm1, 272(%rsp)
    movaps	%xmm3, 304(%rsp)
    movaps	%xmm2, 288(%rsp)
    movaps	256(%rsp), %xmm0
    movaps	272(%rsp), %xmm1
    movaps	288(%rsp), %xmm2
    movaps	304(%rsp), %xmm3
    movaps	%xmm0, 64(%rsp)
    movaps	320(%rsp), %xmm0
    movaps	%xmm0, 128(%rsp)
    movaps	336(%rsp), %xmm0
    movaps	%xmm0, 144(%rsp)
    movaps	%xmm3, 112(%rsp)
    movaps	%xmm2, 96(%rsp)
    movaps	%xmm1, 80(%rsp)
    movq	$0, 160(%rsp)
    movb	$64, 168(%rsp)
    movb	%dl, 169(%rsp)
    movb	%dil, 240(%rsp)
    movb	%dil, 170(%rsp)
    testq	%r15, %r15
    je	.LBB2_49
    movl	%edx, %r12d
    movb	$64, %al
    xorl	%ecx, %ecx
    movl	%edx, %edi
    leaq	-1(%r15), %rbx
    cmpq	%rsi, %rbx
    jb	.LBB2_37
.LBB2_59:
    movq	%rbx, %rdi
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check
.LBB2_39:
    movzbl	%al, %edx
    movzbl	%dil, %r8d
    leaq	256(%rsp), %rdi
    leaq	64(%rsp), %rsi
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
.LBB2_41:
    movaps	256(%rsp), %xmm0
    movaps	272(%rsp), %xmm1
    movq	56(%rsp), %rax
    movups	(%rax), %xmm2
    movups	16(%rax), %xmm3
    movaps	%xmm3, 80(%rsp)
    movaps	%xmm2, 64(%rsp)
    movaps	%xmm0, 96(%rsp)
    movaps	%xmm1, 112(%rsp)
    leaq	704(%rsp), %rax
    movaps	16(%rax), %xmm0
    leaq	128(%rsp), %rcx
    movaps	%xmm0, 16(%rcx)
    movaps	(%rax), %xmm0
    movaps	%xmm0, (%rcx)
    movq	$0, 160(%rsp)
    movb	$64, 168(%rsp)
    movb	%r12b, 169(%rsp)
    movzbl	240(%rsp), %eax
    movb	%al, 170(%rsp)
    testq	%rbx, %rbx
    je	.LBB2_49
    shlq	$5, %r15
    leaq	576(%rsp), %rax
    addq	%rax, %r15
    addq	$108, %r15
    movzbl	%r12b, %r14d
    jmp	.LBB2_43
    .p2align	4
.LBB2_47:
    leaq	256(%rsp), %rdi
    leaq	64(%rsp), %rsi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
.LBB2_48:
    decq	%rbx
    movaps	256(%rsp), %xmm0
    movaps	272(%rsp), %xmm1
    movups	(%r15), %xmm2
    movups	16(%r15), %xmm3
    movaps	%xmm3, 80(%rsp)
    movaps	%xmm2, 64(%rsp)
    movaps	%xmm0, 96(%rsp)
    movaps	%xmm1, 112(%rsp)
    leaq	704(%rsp), %rax
    movaps	16(%rax), %xmm0
    leaq	128(%rsp), %rcx
    movaps	%xmm0, 16(%rcx)
    movaps	(%rax), %xmm0
    movaps	%xmm0, (%rcx)
    movq	$0, 160(%rsp)
    movb	$64, 168(%rsp)
    movb	%r12b, 169(%rsp)
    movzbl	240(%rsp), %eax
    movb	%al, 170(%rsp)
    addq	$-32, %r15
    testq	%rbx, %rbx
    je	.LBB2_49
.LBB2_43:
    movaps	(%rcx), %xmm0
    movaps	16(%rcx), %xmm1
    movaps	%xmm1, 272(%rsp)
    movaps	%xmm0, 256(%rsp)
    cmpl	$2, %r13d
    jb	.LBB2_47
    cmpl	$1, 496(%rsp)
    jne	.LBB2_45
    leaq	256(%rsp), %rdi
    leaq	64(%rsp), %rsi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    jmp	.LBB2_48
    .p2align	4
.LBB2_45:
    leaq	256(%rsp), %rdi
    leaq	64(%rsp), %rsi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    jmp	.LBB2_48
.LBB2_49:
    movaps	176(%rsp), %xmm0
    movaps	%xmm0, 368(%rsp)
    movq	160(%rsp), %rax
    movq	%rax, 352(%rsp)
    movzbl	168(%rsp), %eax
    movb	%al, 360(%rsp)
    movzbl	169(%rsp), %eax
    movb	%al, 361(%rsp)
    movzbl	170(%rsp), %eax
    movb	%al, 362(%rsp)
    movl	171(%rsp), %eax
    movl	%eax, 363(%rsp)
    movzbl	175(%rsp), %eax
    movb	%al, 367(%rsp)
    movaps	144(%rsp), %xmm0
    movaps	%xmm0, 336(%rsp)
    movaps	128(%rsp), %xmm0
    movaps	%xmm0, 320(%rsp)
    movaps	64(%rsp), %xmm0
    movaps	80(%rsp), %xmm1
    movaps	96(%rsp), %xmm2
    movaps	112(%rsp), %xmm3
    movaps	%xmm3, 304(%rsp)
    movaps	%xmm2, 288(%rsp)
    movaps	%xmm1, 272(%rsp)
    movaps	%xmm0, 256(%rsp)
.LBB2_50:
    movb	$0, 384(%rsp)
    movq	520(%rsp), %r15
    testq	%r15, %r15
    movq	536(%rsp), %r14
    je	.LBB2_58
    movq	%r15, %rax
    shrq	$6, %rax
    je	.LBB2_57
    movq	%rax, 528(%rsp)
    movabsq	$9223372036854775744, %r12
    movq	352(%rsp), %rax
    movq	%rax, 56(%rsp)
    andq	%r15, %r12
    je	.LBB2_55
    movzbl	361(%rsp), %eax
    orb	$8, %al
    xorl	%r13d, %r13d
    movzbl	%al, %eax
    movl	%eax, 240(%rsp)
    movzbl	362(%rsp), %eax
    movl	%eax, 496(%rsp)
    movzbl	360(%rsp), %r15d
    movq	56(%rsp), %rbx
    .p2align	4
.LBB2_54:
    movl	240(%rsp), %eax
    movl	%eax, (%rsp)
    leaq	64(%rsp), %rdi
    movl	496(%rsp), %esi
    leaq	320(%rsp), %rdx
    leaq	256(%rsp), %rcx
    movl	%r15d, %r8d
    movq	%rbx, %r9
    callq	_RNvMNtCs20BMoXMH99Z_6blake38platformNtB2_8Platform12compress_xof
    movups	64(%rsp), %xmm0
    movups	80(%rsp), %xmm1
    movups	96(%rsp), %xmm2
    movups	112(%rsp), %xmm3
    movups	%xmm3, 48(%r14,%r13)
    movups	%xmm2, 32(%r14,%r13)
    movups	%xmm1, 16(%r14,%r13)
    movups	%xmm0, (%r14,%r13)
    incq	%rbx
    addq	$64, %r13
    cmpq	%r13, %r12
    jne	.LBB2_54
.LBB2_55:
    movq	56(%rsp), %rax
    addq	528(%rsp), %rax
    movq	%rax, 352(%rsp)
    movq	520(%rsp), %r15
    andq	$63, %r15
    je	.LBB2_58
    addq	%r12, %r14
.LBB2_57:
    leaq	320(%rsp), %rdx
    movq	352(%rsp), %r9
    movzbl	361(%rsp), %eax
    orb	$8, %al
    movzbl	362(%rsp), %esi
    movl	360(%rsp), %r8d
    movzbl	%al, %eax
    movl	%eax, (%rsp)
    leaq	64(%rsp), %rbx
    leaq	256(%rsp), %rcx
    movq	%rbx, %rdi
    callq	_RNvMNtCs20BMoXMH99Z_6blake38platformNtB2_8Platform12compress_xof
    cmpq	$64, %r15
    movl	$64, %edx
    cmovbq	%r15, %rdx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	*asmr_private_memcpy@GOTPCREL(%rip)
.LBB2_58:
    leaq	-40(%rbp), %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    .cfi_def_cfa %rsp, 8
    retq
.LBB2_62:
    .cfi_def_cfa %rbp, 16
    xorl	%edi, %edi
    movq	%r15, %rsi
    movq	%r13, %rdx
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB2_31:
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%r13, %rdx
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB2_2:
    callq	_RNvNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx28init_get10init_inner
    testb	%al, %al
    je	.LBB2_3
    jmp	.LBB2_7
.LBB2_60:
    leaq	736(%rsp), %rdi
    callq	_RINvNtCs8uuN1nrGffB_4core9panicking13assert_failedyyEB4_
.LBB2_4:
    movl	$1, %eax
    xorl	%ecx, %ecx
    #APP

    movq	%rbx, %rsi
    cpuid
    xchgq	%rbx, %rsi

    #NO_APP
    movl	%ecx, %ebx
    movl	$7, %eax
    xorl	%ecx, %ecx
    #APP

    movq	%rbx, %rsi
    cpuid
    xchgq	%rbx, %rsi

    #NO_APP
    movl	$7, %eax
    movl	$1, %ecx
    #APP

    movq	%rbx, %rsi
    cpuid
    xchgq	%rbx, %rsi

    #NO_APP
    shrl	$19, %ebx
    andl	$1, %ebx
    movb	%bl, _RNvNtNvNtCs20BMoXMH99Z_6blake38platform14sse41_detected9has_sse417STORAGE.0(%rip)
    jmp	.LBB2_6
.LBB2_61:
    callq	_RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed
.LBB2_64:
    movq	%r15, %rdi
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check
.Lfunc_end2:
    .size	blake3_xof, .Lfunc_end2-blake3_xof
    .cfi_endproc

    .section	.text._RINvCs20BMoXMH99Z_6blake316hash_all_at_onceNtNtB2_4join10SerialJoinEB2_,"ax",@progbits
    .p2align	4
    .type	_RINvCs20BMoXMH99Z_6blake316hash_all_at_onceNtNtB2_4join10SerialJoinEB2_,@function
_RINvCs20BMoXMH99Z_6blake316hash_all_at_onceNtNtB2_4join10SerialJoinEB2_:
.Lfunc_begin3:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    andq	$-64, %rsp
    subq	$256, %rsp
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	%rdi, %rbx
    movzbl	_RNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx27STORAGE.0(%rip), %eax
    movb	$3, %r14b
    cmpb	$1, %al
    je	.LBB3_7
    movzbl	%al, %eax
    cmpl	$255, %eax
    je	.LBB3_2
.LBB3_3:
    movzbl	_RNvNtNvNtCs20BMoXMH99Z_6blake38platform14sse41_detected9has_sse417STORAGE.0(%rip), %eax
    cmpb	$-1, %al
    je	.LBB3_4
    cmpb	$1, %al
    sete	%r14b
.LBB3_6:
    incb	%r14b
.LBB3_7:
    cmpq	$1025, %rdx
    jae	.LBB3_8
    leaq	128(%rsp), %r12
    xorps	%xmm0, %xmm0
    movaps	%xmm0, 112(%rsp)
    movaps	%xmm0, 96(%rsp)
    movaps	%xmm0, 80(%rsp)
    movaps	%xmm0, 64(%rsp)
    movups	(%rcx), %xmm0
    movups	16(%rcx), %xmm1
    movaps	%xmm0, (%r12)
    movaps	%xmm1, 16(%r12)
    movq	$0, 160(%rsp)
    movw	$0, 168(%rsp)
    movb	%r8b, 170(%rsp)
    movb	%r14b, 171(%rsp)
    leaq	64(%rsp), %rdi
    callq	_RNvMsc_Cs20BMoXMH99Z_6blake3NtB5_10ChunkState6update
    cmpb	$0, 169(%rsp)
    sete	%r15b
    orb	170(%rsp), %r15b
    orb	$2, %r15b
    movzbl	168(%rsp), %eax
    movq	160(%rsp), %r13
    movzbl	171(%rsp), %r14d
    movaps	(%r12), %xmm0
    movaps	16(%r12), %xmm1
    movaps	%xmm1, 80(%rbx)
    movaps	%xmm0, 64(%rbx)
    movaps	80(%rsp), %xmm0
    movaps	96(%rsp), %xmm1
    movaps	112(%rsp), %xmm2
    movaps	%xmm0, 16(%rbx)
    movaps	%xmm1, 32(%rbx)
    movaps	%xmm2, 48(%rbx)
    movaps	64(%rsp), %xmm0
    movaps	%xmm0, (%rbx)
    jmp	.LBB3_10
.LBB3_8:
    movzbl	%r14b, %eax
    movl	%eax, (%rsp)
    movzbl	%r8b, %r15d
    xorl	%r13d, %r13d
    movq	%rbx, %rdi
    movq	%rcx, %r12
    xorl	%r8d, %r8d
    movl	%r15d, %r9d
    callq	_RINvCs20BMoXMH99Z_6blake331compress_subtree_to_parent_nodeNtNtB2_4join10SerialJoinEB2_
    orb	$4, %r15b
    movups	(%r12), %xmm0
    movups	16(%r12), %xmm1
    movaps	%xmm1, 80(%rbx)
    movaps	%xmm0, 64(%rbx)
    movb	$64, %al
.LBB3_10:
    movb	%al, 104(%rbx)
    movq	%r13, 96(%rbx)
    movb	%r15b, 105(%rbx)
    movb	%r14b, 106(%rbx)
    leaq	-40(%rbp), %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    .cfi_def_cfa %rsp, 8
    retq
.LBB3_2:
    .cfi_def_cfa %rbp, 16
    movq	%rdx, 56(%rsp)
    movq	%rcx, %r13
    movq	%rsi, %r12
    movl	%r8d, %r15d
    callq	_RNvNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx28init_get10init_inner
    movl	%r15d, %r8d
    movq	%r12, %rsi
    movq	%r13, %rcx
    movq	56(%rsp), %rdx
    testb	%al, %al
    je	.LBB3_3
    jmp	.LBB3_7
.LBB3_4:
    movq	%rcx, %rdi
    xorl	%ecx, %ecx
    movl	$1, %eax
    movq	%rdx, %r9
    #APP

    movq	%rbx, %r10
    cpuid
    xchgq	%rbx, %r10

    #NO_APP
    movl	%ecx, %r14d
    xorl	%ecx, %ecx
    movl	$7, %eax
    #APP

    movq	%rbx, %r10
    cpuid
    xchgq	%rbx, %r10

    #NO_APP
    movl	$7, %eax
    movl	$1, %ecx
    #APP

    movq	%rbx, %r10
    cpuid
    xchgq	%rbx, %r10

    #NO_APP
    movq	%rdi, %rcx
    movq	%r9, %rdx
    shrl	$19, %r14d
    andl	$1, %r14d
    movb	%r14b, _RNvNtNvNtCs20BMoXMH99Z_6blake38platform14sse41_detected9has_sse417STORAGE.0(%rip)
    jmp	.LBB3_6
.Lfunc_end3:
    .size	_RINvCs20BMoXMH99Z_6blake316hash_all_at_onceNtNtB2_4join10SerialJoinEB2_, .Lfunc_end3-_RINvCs20BMoXMH99Z_6blake316hash_all_at_onceNtNtB2_4join10SerialJoinEB2_
    .cfi_endproc

    .section	.text._RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place,@function
_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place:
.Lfunc_begin4:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movl	%r8d, -100(%rsp)
    movq	%rsi, %r13
    movl	(%rsi), %ebx
    movl	%ebx, -40(%rsp)
    movl	8(%rsi), %ebp
    movl	%ebp, -68(%rsp)
    movl	16(%rsi), %r11d
    movl	%r11d, -48(%rsp)
    movl	16(%rdi), %esi
    movl	20(%rdi), %eax
    movl	24(%rdi), %r8d
    movl	%ecx, %r10d
    shrq	$32, %rcx
    movl	(%rdi), %r9d
    movq	%rdi, %r12
    addl	%ebx, %r9d
    addl	%esi, %r9d
    movl	%r9d, %r15d
    xorl	%r10d, %r15d
    roll	$16, %r15d
    leal	1779033703(%r15), %edi
    xorl	%esi, %edi
    roll	$20, %edi
    movzbl	%dl, %edx
    movl	4(%r12), %r10d
    addl	%ebp, %r10d
    b3_add_xor_rol %eax, %r10d, %ecx, 16
    leal	-1150833019(%rcx), %r14d
    xorl	%eax, %r14d
    movl	8(%r12), %ebp
    addl	%r11d, %ebp
    b3_add_xor_rol %r8d, %ebp, %edx, 16
    leal	1013904242(%rdx), %r11d
    xorl	%r8d, %r11d
    movl	4(%r13), %eax
    movl	%eax, -72(%rsp)
    addl	%eax, %r9d
    addl	%edi, %r9d
    movl	%r9d, %eax
    xorl	%r15d, %eax
    roll	$24, %eax
    movq	%rax, -24(%rsp)
    addl	%r15d, %eax
    addl	$1779033703, %eax
    movl	%eax, -32(%rsp)
    xorl	%eax, %edi
    roll	$25, %edi
    movl	%edi, -12(%rsp)
    movzbl	-100(%rsp), %eax
    roll	$20, %r14d
    movl	12(%r13), %esi
    movl	%esi, -52(%rsp)
    addl	%esi, %r10d
    addl	%r14d, %r10d
    movl	%r10d, %ebx
    xorl	%ecx, %ebx
    roll	$24, %ebx
    addl	%ebx, %ecx
    addl	$-1150833019, %ecx
    movl	%ecx, -92(%rsp)
    xorl	%ecx, %r14d
    roll	$25, %r14d
    roll	$20, %r11d
    movl	20(%r13), %ecx
    movl	%ecx, -60(%rsp)
    addl	%ecx, %ebp
    addl	%r11d, %ebp
    movl	%ebp, %r8d
    xorl	%edx, %r8d
    roll	$24, %r8d
    leal	(%r8,%rdx), %r15d
    b3_add_xor_rol $1013904242, %r15d, %r11d, 25
    movl	24(%r13), %ecx
    movl	%ecx, -28(%rsp)
    movq	%r12, -8(%rsp)
    movl	12(%r12), %esi
    addl	%ecx, %esi
    movl	28(%r12), %edx
    b3_add_xor_rol %edx, %esi, %eax, 16
    leal	-1521486534(%rax), %r12d
    xorl	%edx, %r12d
    roll	$20, %r12d
    movl	28(%r13), %ecx
    movl	%ecx, -56(%rsp)
    addl	%ecx, %esi
    addl	%r12d, %esi
    movl	%esi, %edi
    xorl	%eax, %edi
    roll	$24, %edi
    leal	(%rdi,%rax), %edx
    b3_add_xor_rol $-1521486534, %edx, %r12d, 25
    movl	32(%r13), %eax
    movl	%eax, -76(%rsp)
    b3_mix_half %eax, %r9d, %r14d, %r15d, %edi, 16, 20
    movl	36(%r13), %ecx
    movl	%ecx, -80(%rsp)
    addl	%ecx, %r9d
    b3_add_xor_rol %r14d, %r9d, %edi, 24
    addl	%edi, %r15d
    movl	%r15d, -96(%rsp)
    xorl	%r15d, %r14d
    roll	$25, %r14d
    movl	40(%r13), %eax
    movl	%eax, -36(%rsp)
    addl	%eax, %r10d
    addl	%r11d, %r10d
    movq	-24(%rsp), %rcx
    xorl	%r10d, %ecx
    roll	$16, %ecx
    movl	%edx, %eax
    addl	%ecx, %eax
    movq	%rcx, %rdx
    xorl	%eax, %r11d
    roll	$20, %r11d
    movl	44(%r13), %ecx
    movl	%ecx, -84(%rsp)
    addl	%ecx, %r10d
    b3_add_xor_rol %r11d, %r10d, %edx, 24
    addl	%edx, %eax
    movl	%eax, -100(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    movl	48(%r13), %eax
    movl	%eax, -24(%rsp)
    addl	%eax, %ebp
    b3_add_xor_rol %r12d, %ebp, %ebx, 16
    movl	-32(%rsp), %r15d
    b3_add_xor_rol %ebx, %r15d, %r12d, 20
    movl	52(%r13), %eax
    movl	%eax, -64(%rsp)
    b3_mix_half %eax, %ebp, %r12d, %r15d, %ebx, 24, 25
    movl	56(%r13), %eax
    movl	%eax, -44(%rsp)
    movl	60(%r13), %ecx
    movl	%ecx, -88(%rsp)
    addl	%eax, %esi
    movl	-12(%rsp), %eax
    b3_add_xor_rol %eax, %esi, %r8d, 16
    movl	-92(%rsp), %r13d
    b3_add_xor_rol %r8d, %r13d, %eax, 20
    b3_mix_half %ecx, %esi, %eax, %r13d, %r8d, 24, 25
    addl	-68(%rsp), %r9d
    addl	%eax, %r9d
    movq	%rdx, %rcx
    xorl	%r9d, %ecx
    roll	$16, %ecx
    b3_add_xor_rol %ecx, %r15d, %eax, 20
    b3_mix_half -28(%rsp), %r9d, %eax, %r15d, %ecx, 24, 25
    movl	%eax, %edx
    b3_mix_half -52(%rsp), %r10d, %r14d, %r13d, %ebx, 16, 20
    addl	-36(%rsp), %r10d
    b3_add_xor_rol %r14d, %r10d, %ebx, 24
    addl	%ebx, %r13d
    movl	%r13d, -92(%rsp)
    xorl	%r13d, %r14d
    roll	$25, %r14d
    addl	-56(%rsp), %ebp
    b3_add_xor_rol %r11d, %ebp, %r8d, 16
    movl	-96(%rsp), %r13d
    b3_add_xor_rol %r8d, %r13d, %r11d, 20
    b3_mix_half -40(%rsp), %ebp, %r11d, %r13d, %r8d, 24, 25
    addl	-48(%rsp), %esi
    b3_add_xor_rol %r12d, %esi, %edi, 16
    movl	-100(%rsp), %eax
    b3_add_xor_rol %edi, %eax, %r12d, 20
    b3_mix_half -64(%rsp), %esi, %r12d, %eax, %edi, 24, 25
    b3_mix_half -72(%rsp), %r9d, %r14d, %r13d, %edi, 16, 20
    b3_mix_half -84(%rsp), %r9d, %r14d, %r13d, %edi, 24, 25
    b3_mix_half -24(%rsp), %r10d, %r11d, %eax, %ecx, 16, 20
    addl	-60(%rsp), %r10d
    b3_add_xor_rol %r11d, %r10d, %ecx, 24
    addl	%ecx, %eax
    movl	%eax, -100(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    b3_mix_half -80(%rsp), %ebp, %r12d, %r15d, %ebx, 16, 20
    b3_mix_half -44(%rsp), %ebp, %r12d, %r15d, %ebx, 24, 25
    addl	-88(%rsp), %esi
    b3_add_xor_rol %edx, %esi, %r8d, 16
    movl	-92(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %edx, 20
    b3_mix_half -76(%rsp), %esi, %edx, %eax, %r8d, 24, 25
    b3_mix_half -52(%rsp), %r9d, %edx, %r15d, %ecx, 16, 20
    addl	-48(%rsp), %r9d
    b3_add_xor_rol %edx, %r9d, %ecx, 24
    addl	%ecx, %r15d
    movl	%r15d, -32(%rsp)
    xorl	%r15d, %edx
    roll	$25, %edx
    b3_mix_half -36(%rsp), %r10d, %r14d, %eax, %ebx, 16, 20
    addl	-24(%rsp), %r10d
    b3_add_xor_rol %r14d, %r10d, %ebx, 24
    addl	%ebx, %eax
    movl	%eax, -92(%rsp)
    xorl	%eax, %r14d
    roll	$25, %r14d
    b3_mix_half -64(%rsp), %ebp, %r11d, %r13d, %r8d, 16, 20
    b3_mix_half -68(%rsp), %ebp, %r11d, %r13d, %r8d, 24, 25
    addl	-56(%rsp), %esi
    b3_add_xor_rol %r12d, %esi, %edi, 16
    movl	-100(%rsp), %eax
    b3_add_xor_rol %edi, %eax, %r12d, 20
    b3_mix_half -44(%rsp), %esi, %r12d, %eax, %edi, 24, 25
    b3_mix_half -28(%rsp), %r9d, %r14d, %r13d, %edi, 16, 20
    addl	-60(%rsp), %r9d
    b3_add_xor_rol %r14d, %r9d, %edi, 24
    addl	%edi, %r13d
    movl	%r13d, -96(%rsp)
    xorl	%r13d, %r14d
    roll	$25, %r14d
    addl	-80(%rsp), %r10d
    addl	%r11d, %r10d
    movq	%rcx, %r15
    xorl	%r10d, %r15d
    roll	$16, %r15d
    b3_add_xor_rol %r15d, %eax, %r11d, 20
    addl	-40(%rsp), %r10d
    b3_add_xor_rol %r11d, %r10d, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -100(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    addl	-84(%rsp), %ebp
    b3_add_xor_rol %r12d, %ebp, %ebx, 16
    movl	-32(%rsp), %eax
    b3_add_xor_rol %ebx, %eax, %r12d, 20
    addl	-88(%rsp), %ebp
    b3_add_xor_rol %r12d, %ebp, %ebx, 24
    addl	%ebx, %eax
    xorl	%eax, %r12d
    movl	%eax, %ecx
    roll	$25, %r12d
    addl	-76(%rsp), %esi
    b3_add_xor_rol %edx, %esi, %r8d, 16
    movl	-92(%rsp), %r13d
    b3_add_xor_rol %r8d, %r13d, %edx, 20
    b3_mix_half -72(%rsp), %esi, %edx, %r13d, %r8d, 24, 25
    b3_mix_half -36(%rsp), %r9d, %edx, %ecx, %r15d, 16, 20
    b3_mix_half -56(%rsp), %r9d, %edx, %ecx, %r15d, 24, 25
    b3_mix_half -24(%rsp), %r10d, %r14d, %r13d, %ebx, 16, 20
    b3_mix_half -80(%rsp), %r10d, %r14d, %r13d, %ebx, 24, 25
    addl	-44(%rsp), %ebp
    b3_add_xor_rol %r11d, %ebp, %r8d, 16
    movl	-96(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %r11d, 20
    addl	-52(%rsp), %ebp
    b3_add_xor_rol %r11d, %ebp, %r8d, 24
    addl	%r8d, %eax
    movl	%eax, -96(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    addl	-64(%rsp), %esi
    b3_add_xor_rol %r12d, %esi, %edi, 16
    movl	-100(%rsp), %eax
    b3_add_xor_rol %edi, %eax, %r12d, 20
    addl	-88(%rsp), %esi
    b3_add_xor_rol %r12d, %esi, %edi, 24
    addl	%edi, %eax
    movl	%eax, -100(%rsp)
    xorl	%eax, %r12d
    roll	$25, %r12d
    addl	-48(%rsp), %r9d
    b3_add_xor_rol %r14d, %r9d, %edi, 16
    movl	-96(%rsp), %eax
    b3_add_xor_rol %edi, %eax, %r14d, 20
    addl	-40(%rsp), %r9d
    b3_add_xor_rol %r14d, %r9d, %edi, 24
    addl	%edi, %eax
    movl	%eax, -96(%rsp)
    xorl	%eax, %r14d
    roll	$25, %r14d
    addl	-84(%rsp), %r10d
    b3_add_xor_rol %r11d, %r10d, %r15d, 16
    movl	-100(%rsp), %eax
    b3_add_xor_rol %r15d, %eax, %r11d, 20
    addl	-68(%rsp), %r10d
    b3_add_xor_rol %r11d, %r10d, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -100(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    b3_mix_half -60(%rsp), %ebp, %r12d, %ecx, %ebx, 16, 20
    b3_mix_half -76(%rsp), %ebp, %r12d, %ecx, %ebx, 24, 25
    b3_mix_half -72(%rsp), %esi, %edx, %r13d, %r8d, 16, 20
    b3_mix_half -28(%rsp), %esi, %edx, %r13d, %r8d, 24, 25
    b3_mix_half -24(%rsp), %r9d, %edx, %ecx, %r15d, 16, 20
    b3_mix_half -64(%rsp), %r9d, %edx, %ecx, %r15d, 24, 25
    b3_mix_half -80(%rsp), %r10d, %r14d, %r13d, %ebx, 16, 20
    b3_mix_half -84(%rsp), %r10d, %r14d, %r13d, %ebx, 24, 25
    addl	-88(%rsp), %ebp
    b3_add_xor_rol %r11d, %ebp, %r8d, 16
    movl	-96(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %r11d, 20
    addl	-36(%rsp), %ebp
    b3_add_xor_rol %r11d, %ebp, %r8d, 24
    addl	%r8d, %eax
    movl	%eax, -96(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    addl	-44(%rsp), %esi
    b3_add_xor_rol %r12d, %esi, %edi, 16
    movl	-100(%rsp), %eax
    b3_add_xor_rol %edi, %eax, %r12d, 20
    addl	-76(%rsp), %esi
    b3_add_xor_rol %r12d, %esi, %edi, 24
    addl	%edi, %eax
    movl	%eax, -100(%rsp)
    xorl	%eax, %r12d
    roll	$25, %r12d
    addl	-56(%rsp), %r9d
    b3_add_xor_rol %r14d, %r9d, %edi, 16
    movl	-96(%rsp), %eax
    b3_add_xor_rol %edi, %eax, %r14d, 20
    addl	-68(%rsp), %r9d
    b3_add_xor_rol %r14d, %r9d, %edi, 24
    addl	%edi, %eax
    movl	%eax, -96(%rsp)
    xorl	%eax, %r14d
    roll	$25, %r14d
    addl	-60(%rsp), %r10d
    b3_add_xor_rol %r11d, %r10d, %r15d, 16
    movl	-100(%rsp), %eax
    b3_add_xor_rol %r15d, %eax, %r11d, 20
    addl	-52(%rsp), %r10d
    b3_add_xor_rol %r11d, %r10d, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -100(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    addl	-40(%rsp), %ebp
    b3_add_xor_rol %r12d, %ebp, %ebx, 16
    movl	%ecx, %eax
    b3_add_xor_rol %ebx, %eax, %r12d, 20
    b3_mix_half -72(%rsp), %ebp, %r12d, %eax, %ebx, 24, 25
    b3_mix_half -28(%rsp), %esi, %edx, %r13d, %r8d, 16, 20
    b3_mix_half -48(%rsp), %esi, %edx, %r13d, %r8d, 24, 25
    b3_mix_half -80(%rsp), %r9d, %edx, %eax, %r15d, 16, 20
    addl	-44(%rsp), %r9d
    b3_add_xor_rol %edx, %r9d, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -32(%rsp)
    movq	%r15, %rcx
    xorl	%eax, %edx
    roll	$25, %edx
    movl	%edx, -12(%rsp)
    b3_mix_half -84(%rsp), %r10d, %r14d, %r13d, %ebx, 16, 20
    addl	-60(%rsp), %r10d
    b3_add_xor_rol %r14d, %r10d, %ebx, 24
    addl	%ebx, %r13d
    movl	%r13d, -92(%rsp)
    xorl	%r13d, %r14d
    roll	$25, %r14d
    addl	-76(%rsp), %ebp
    b3_add_xor_rol %r11d, %ebp, %r8d, 16
    movl	-96(%rsp), %r15d
    b3_add_xor_rol %r8d, %r15d, %r11d, 20
    b3_mix_half -24(%rsp), %ebp, %r11d, %r15d, %r8d, 24, 25
    addl	-88(%rsp), %esi
    b3_add_xor_rol %r12d, %esi, %edi, 16
    movl	-100(%rsp), %edx
    b3_add_xor_rol %edi, %edx, %r12d, 20
    b3_mix_half -72(%rsp), %esi, %r12d, %edx, %edi, 24, 25
    b3_mix_half -64(%rsp), %r9d, %r14d, %r15d, %edi, 16, 20
    addl	-52(%rsp), %r9d
    addl	%r14d, %r9d
    xorl	%r9d, %edi
    addl	-84(%rsp), %r9d
    addl	-40(%rsp), %r10d
    addl	%r11d, %r10d
    movq	%rcx, %r13
    xorl	%r10d, %r13d
    roll	$16, %r13d
    b3_add_xor_rol %r13d, %edx, %r11d, 20
    addl	-36(%rsp), %r10d
    b3_add_xor_rol %r11d, %r10d, %r13d, 24
    addl	-48(%rsp), %esi
    movl	-12(%rsp), %ecx
    b3_add_xor_rol %ecx, %esi, %r8d, 16
    movl	-92(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %ecx, 20
    addl	%r13d, %edx
    movl	%edx, -100(%rsp)
    addl	-56(%rsp), %esi
    b3_add_xor_rol %ecx, %esi, %r8d, 24
    addl	%r8d, %eax
    movl	%eax, -92(%rsp)
    xorl	%eax, %ecx
    roll	$25, %ecx
    addl	%ecx, %r9d
    xorl	%r9d, %r13d
    addl	-88(%rsp), %r9d
    roll	$24, %edi
    addl	%edi, %r15d
    movl	%r15d, -96(%rsp)
    xorl	%r15d, %r14d
    roll	$25, %r14d
    addl	-68(%rsp), %ebp
    b3_add_xor_rol %r12d, %ebp, %ebx, 16
    movl	-32(%rsp), %r15d
    b3_add_xor_rol %ebx, %r15d, %r12d, 20
    addl	-60(%rsp), %r10d
    movl	-28(%rsp), %eax
    addl	%eax, %ebp
    b3_add_xor_rol %r12d, %ebp, %ebx, 24
    addl	%ebx, %r15d
    addl	%r14d, %r10d
    xorl	%r10d, %ebx
    addl	-40(%rsp), %r10d
    addl	-72(%rsp), %ebp
    xorl	%edx, %r11d
    roll	$25, %r11d
    addl	%r11d, %ebp
    xorl	%ebp, %r8d
    addl	-80(%rsp), %ebp
    xorl	%r15d, %r12d
    roll	$25, %r12d
    addl	-76(%rsp), %esi
    addl	%r12d, %esi
    xorl	%esi, %edi
    addl	%eax, %esi
    roll	$16, %r13d
    b3_add_xor_rol %r13d, %r15d, %ecx, 20
    addl	%ecx, %r9d
    xorl	%r9d, %r13d
    movq	%r13, %rdx
    roll	$16, %ebx
    movl	-92(%rsp), %eax
    b3_add_xor_rol %ebx, %eax, %r14d, 20
    b3_add_xor_rol %r14d, %r10d, %ebx, 24
    addl	%ebx, %eax
    movl	%eax, -92(%rsp)
    xorl	%eax, %r14d
    roll	$25, %r14d
    roll	$16, %edi
    movl	-100(%rsp), %eax
    b3_add_xor_rol %edi, %eax, %r12d, 20
    b3_add_xor_rol %r12d, %esi, %edi, 24
    addl	-44(%rsp), %r9d
    addl	%edi, %eax
    movl	%eax, -100(%rsp)
    addl	%r14d, %r9d
    xorl	%r9d, %edi
    addl	-36(%rsp), %r9d
    addl	-68(%rsp), %r10d
    roll	$24, %edx
    addl	%edx, %r15d
    roll	$16, %r8d
    movl	-96(%rsp), %r13d
    b3_add_xor_rol %r8d, %r13d, %r11d, 20
    b3_add_xor_rol %r11d, %ebp, %r8d, 24
    b3_add_xor_rol %r8d, %r13d, %r11d, 25
    addl	%r11d, %r10d
    xorl	%r10d, %edx
    addl	-24(%rsp), %r10d
    addl	-52(%rsp), %ebp
    xorl	%eax, %r12d
    roll	$25, %r12d
    addl	%r12d, %ebp
    xorl	%ebp, %ebx
    addl	-48(%rsp), %ebp
    xorl	%r15d, %ecx
    roll	$25, %ecx
    addl	-56(%rsp), %esi
    addl	%ecx, %esi
    xorl	%esi, %r8d
    addl	-64(%rsp), %esi
    roll	$16, %edi
    b3_add_xor_rol %edi, %r13d, %r14d, 20
    addl	%r14d, %r9d
    xorl	%r9d, %edi
    roll	$16, %ebx
    b3_add_xor_rol %ebx, %r15d, %r12d, 20
    b3_add_xor_rol %r12d, %ebp, %ebx, 24
    addl	%ebx, %r15d
    xorl	%r15d, %r12d
    xorl	%r9d, %r15d
    movq	-8(%rsp), %rax
    movl	%r15d, (%rax)
    roll	$16, %edx
    movl	-100(%rsp), %r9d
    addl	%edx, %r9d
    xorl	%r9d, %r11d
    movl	%r9d, %r15d
    roll	$20, %r11d
    addl	%r11d, %r10d
    xorl	%r10d, %edx
    roll	$16, %r8d
    movl	-92(%rsp), %r9d
    b3_add_xor_rol %r8d, %r9d, %ecx, 20
    b3_add_xor_rol %ecx, %esi, %r8d, 24
    addl	%r8d, %r9d
    xorl	%r9d, %ecx
    xorl	%r10d, %r9d
    movl	%r9d, 4(%rax)
    roll	$24, %edi
    addl	%edi, %r13d
    xorl	%r13d, %r14d
    xorl	%r13d, %ebp
    movl	%ebp, 8(%rax)
    roll	$24, %edx
    addl	%edx, %r15d
    xorl	%r15d, %r11d
    xorl	%r15d, %esi
    movl	%esi, 12(%rax)
    roll	$25, %ecx
    xorl	%edx, %ecx
    movl	%ecx, 16(%rax)
    roll	$25, %r14d
    xorl	%r14d, %ebx
    movl	%ebx, 20(%rax)
    roll	$25, %r11d
    xorl	%r11d, %r8d
    movl	%r8d, 24(%rax)
    roll	$25, %r12d
    xorl	%edi, %r12d
    movl	%r12d, 28(%rax)
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end4:
    .size	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place, .Lfunc_end4-_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    .cfi_endproc

    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0
.LCPI5_0:
    .long	1779033703
    .long	3144134277
    .long	1013904242
    .long	2773480762
    .section	.text._RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place,@function
_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place:
.Lfunc_begin5:
    .cfi_startproc
    movdqu	(%rdi), %xmm2
    movdqu	16(%rdi), %xmm0
    movq	%rcx, %xmm3
    movzbl	%r8b, %eax
    movzbl	%dl, %ecx
    movd	%ecx, %xmm1
    pinsrw	$2, %eax, %xmm1
    punpcklqdq	%xmm1, %xmm3
    movups	(%rsi), %xmm4
    movups	16(%rsi), %xmm12
    movups	32(%rsi), %xmm1
    movups	48(%rsi), %xmm10
    movaps	%xmm4, %xmm9
    movaps	%xmm4, %xmm5
    shufps	$136, %xmm12, %xmm9
    paddd	%xmm0, %xmm2
    paddd	%xmm9, %xmm2
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$16, %xmm4
    pslld	$16, %xmm3
    por	%xmm4, %xmm3
    movdqa	.LCPI5_0(%rip), %xmm4
    paddd	%xmm3, %xmm4
    pxor	%xmm4, %xmm0
    movdqa	%xmm0, %xmm6
    psrld	$12, %xmm6
    pslld	$20, %xmm0
    por	%xmm6, %xmm0
    movaps	%xmm5, %xmm6
    shufps	$221, %xmm12, %xmm6
    paddd	%xmm6, %xmm2
    paddd	%xmm0, %xmm2
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm7
    psrld	$8, %xmm7
    pslld	$24, %xmm3
    por	%xmm7, %xmm3
    paddd	%xmm3, %xmm4
    pxor	%xmm4, %xmm0
    movdqa	%xmm0, %xmm7
    psrld	$7, %xmm7
    pslld	$25, %xmm0
    por	%xmm7, %xmm0
    pshufd	$78, %xmm3, %xmm3
    pshufd	$57, %xmm4, %xmm4
    movaps	%xmm1, %xmm11
    shufps	$136, %xmm10, %xmm11
    paddd	%xmm11, %xmm2
    pshufd	$147, %xmm2, %xmm2
    paddd	%xmm0, %xmm2
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm7
    psrld	$16, %xmm7
    pslld	$16, %xmm3
    por	%xmm7, %xmm3
    paddd	%xmm3, %xmm4
    pxor	%xmm4, %xmm0
    movdqa	%xmm0, %xmm7
    psrld	$12, %xmm7
    pslld	$20, %xmm0
    por	%xmm7, %xmm0
    movaps	%xmm1, %xmm13
    shufps	$125, %xmm10, %xmm13
    shufps	$210, %xmm13, %xmm13
    paddd	%xmm13, %xmm2
    paddd	%xmm0, %xmm2
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm7
    psrld	$8, %xmm7
    pslld	$24, %xmm3
    por	%xmm7, %xmm3
    paddd	%xmm3, %xmm4
    pxor	%xmm4, %xmm0
    movdqa	%xmm0, %xmm7
    psrld	$7, %xmm7
    pslld	$25, %xmm0
    por	%xmm7, %xmm0
    pshufd	$78, %xmm3, %xmm15
    pshufd	$147, %xmm4, %xmm14
    movaps	%xmm9, %xmm3
    shufps	$214, %xmm6, %xmm3
    movaps	%xmm3, -120(%rsp)
    pshufd	$57, %xmm2, %xmm2
    movaps	%xmm5, %xmm4
    movaps	%xmm5, -40(%rsp)
    movaps	%xmm5, %xmm3
    shufps	$62, %xmm12, %xmm3
    paddd	%xmm2, %xmm3
    paddd	%xmm0, %xmm3
    pxor	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm15
    por	%xmm2, %xmm15
    paddd	%xmm15, %xmm14
    pxor	%xmm14, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    movaps	%xmm1, %xmm5
    shufps	$104, %xmm10, %xmm5
    punpcklqdq	%xmm4, %xmm2
    movaps	%xmm5, %xmm4
    shufps	$237, %xmm4, %xmm4
    movaps	%xmm4, -24(%rsp)
    shufps	$227, %xmm9, %xmm9
    unpcklps	%xmm4, %xmm9
    paddd	%xmm3, %xmm9
    paddd	%xmm0, %xmm9
    pxor	%xmm9, %xmm15
    movdqa	%xmm15, %xmm3
    psrld	$8, %xmm3
    pslld	$24, %xmm15
    por	%xmm3, %xmm15
    paddd	%xmm15, %xmm14
    pxor	%xmm14, %xmm0
    movdqa	%xmm0, %xmm3
    psrld	$7, %xmm3
    pslld	$25, %xmm0
    por	%xmm3, %xmm0
    movlhps	%xmm6, %xmm13
    shufps	$228, %xmm13, %xmm10
    punpckhdq	%xmm6, %xmm2
    movdqa	%xmm2, -72(%rsp)
    movaps	%xmm1, %xmm8
    shufps	$36, %xmm13, %xmm8
    movaps	%xmm6, %xmm4
    movaps	%xmm6, %xmm3
    unpckhps	%xmm13, %xmm6
    movaps	%xmm6, -88(%rsp)
    shufps	$36, %xmm10, %xmm13
    pshufd	$147, %xmm9, %xmm10
    pshufd	$78, %xmm15, %xmm7
    movaps	%xmm13, %xmm15
    shufps	$120, %xmm13, %xmm15
    paddd	%xmm15, %xmm10
    paddd	%xmm0, %xmm10
    pxor	%xmm10, %xmm7
    movdqa	%xmm7, %xmm9
    psrld	$16, %xmm9
    pslld	$16, %xmm7
    por	%xmm9, %xmm7
    pshufd	$57, %xmm14, %xmm9
    paddd	%xmm7, %xmm9
    pxor	%xmm9, %xmm0
    movdqa	%xmm0, %xmm14
    psrld	$12, %xmm14
    pslld	$20, %xmm0
    por	%xmm14, %xmm0
    movaps	%xmm1, %xmm14
    shufps	$19, %xmm12, %xmm14
    unpckhpd	%xmm11, %xmm13
    shufps	$140, %xmm14, %xmm11
    shufps	$120, %xmm11, %xmm11
    paddd	%xmm10, %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm10
    psrld	$8, %xmm10
    pslld	$24, %xmm7
    por	%xmm10, %xmm7
    paddd	%xmm7, %xmm9
    pxor	%xmm9, %xmm0
    movdqa	%xmm0, %xmm10
    psrld	$7, %xmm10
    pslld	$25, %xmm0
    por	%xmm10, %xmm0
    pshufd	$57, %xmm11, %xmm10
    shufps	$221, %xmm5, %xmm4
    shufps	$120, %xmm4, %xmm4
    paddd	%xmm10, %xmm4
    pshufd	$78, %xmm7, %xmm10
    paddd	%xmm0, %xmm4
    pxor	%xmm4, %xmm10
    movdqa	%xmm10, %xmm7
    psrld	$16, %xmm7
    pslld	$16, %xmm10
    por	%xmm7, %xmm10
    pshufd	$147, %xmm9, %xmm7
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm9
    psrld	$12, %xmm9
    pslld	$20, %xmm0
    por	%xmm9, %xmm0
    pshufd	$237, %xmm13, %xmm2
    movdqa	%xmm2, -56(%rsp)
    movdqa	-120(%rsp), %xmm11
    punpckldq	%xmm2, %xmm11
    paddd	%xmm4, %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm10
    movdqa	%xmm10, %xmm4
    psrld	$8, %xmm4
    pslld	$24, %xmm10
    por	%xmm4, %xmm10
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm0
    por	%xmm4, %xmm0
    movaps	%xmm1, %xmm9
    movaps	%xmm1, %xmm4
    movaps	%xmm12, %xmm2
    movaps	%xmm12, -104(%rsp)
    shufps	$229, %xmm12, %xmm4
    movaps	%xmm1, %xmm14
    shufps	$44, %xmm4, %xmm14
    unpcklps	-72(%rsp), %xmm15
    movaps	%xmm1, %xmm12
    shufps	$207, %xmm2, %xmm12
    movaps	%xmm15, %xmm4
    shufps	$46, %xmm12, %xmm4
    pshufd	$147, %xmm11, %xmm1
    pshufd	$78, %xmm10, %xmm12
    movaps	%xmm4, %xmm10
    shufps	$44, %xmm14, %xmm4
    movaps	%xmm14, %xmm11
    shufps	$120, %xmm14, %xmm11
    paddd	%xmm11, %xmm1
    paddd	%xmm0, %xmm1
    pxor	%xmm1, %xmm12
    movdqa	%xmm12, %xmm14
    psrld	$16, %xmm14
    pslld	$16, %xmm12
    por	%xmm14, %xmm12
    pshufd	$57, %xmm7, %xmm7
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm14
    psrld	$12, %xmm14
    pslld	$20, %xmm0
    por	%xmm14, %xmm0
    pshufd	$30, %xmm15, %xmm14
    paddd	%xmm1, %xmm14
    paddd	%xmm0, %xmm14
    pxor	%xmm14, %xmm12
    movdqa	%xmm12, %xmm1
    psrld	$8, %xmm1
    pslld	$24, %xmm12
    por	%xmm1, %xmm12
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$7, %xmm1
    pslld	$25, %xmm0
    por	%xmm1, %xmm0
    pshufd	$57, %xmm14, %xmm1
    movaps	%xmm5, %xmm14
    shufps	$221, %xmm13, %xmm14
    shufps	$120, %xmm14, %xmm14
    paddd	%xmm1, %xmm14
    pshufd	$78, %xmm12, %xmm1
    paddd	%xmm0, %xmm14
    pxor	%xmm14, %xmm1
    movdqa	%xmm1, %xmm12
    psrld	$16, %xmm12
    pslld	$16, %xmm1
    por	%xmm12, %xmm1
    pshufd	$147, %xmm7, %xmm7
    paddd	%xmm1, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm12
    psrld	$12, %xmm12
    pslld	$20, %xmm0
    por	%xmm12, %xmm0
    movaps	%xmm8, %xmm12
    shufps	$237, %xmm8, %xmm12
    shufps	$215, %xmm3, %xmm3
    unpcklps	%xmm12, %xmm3
    paddd	%xmm14, %xmm3
    paddd	%xmm0, %xmm3
    pxor	%xmm3, %xmm1
    movdqa	%xmm1, %xmm12
    psrld	$8, %xmm12
    pslld	$24, %xmm1
    por	%xmm12, %xmm1
    paddd	%xmm1, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm12
    psrld	$7, %xmm12
    pslld	$25, %xmm0
    por	%xmm12, %xmm0
    pshufd	$147, %xmm3, %xmm12
    pshufd	$78, %xmm1, %xmm3
    shufps	$120, %xmm10, %xmm10
    paddd	%xmm10, %xmm12
    paddd	%xmm0, %xmm12
    pxor	%xmm12, %xmm3
    movdqa	%xmm3, %xmm1
    psrld	$16, %xmm1
    pslld	$16, %xmm3
    por	%xmm1, %xmm3
    pshufd	$57, %xmm7, %xmm7
    paddd	%xmm3, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$12, %xmm1
    pslld	$20, %xmm0
    por	%xmm1, %xmm0
    movaps	-40(%rsp), %xmm6
    movaps	%xmm6, %xmm1
    shufps	$226, %xmm1, %xmm1
    unpcklps	%xmm1, %xmm11
    pshufd	$30, %xmm11, %xmm1
    paddd	%xmm12, %xmm1
    paddd	%xmm0, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm12
    psrld	$8, %xmm12
    pslld	$24, %xmm3
    por	%xmm12, %xmm3
    paddd	%xmm3, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm12
    psrld	$7, %xmm12
    pslld	$25, %xmm0
    por	%xmm12, %xmm0
    pshufd	$57, %xmm1, %xmm1
    movaps	%xmm13, %xmm12
    shufps	$221, %xmm8, %xmm12
    shufps	$120, %xmm12, %xmm12
    paddd	%xmm1, %xmm12
    pshufd	$78, %xmm3, %xmm14
    paddd	%xmm0, %xmm12
    pxor	%xmm12, %xmm14
    movdqa	%xmm14, %xmm1
    psrld	$16, %xmm1
    pslld	$16, %xmm14
    por	%xmm1, %xmm14
    pshufd	$147, %xmm7, %xmm3
    paddd	%xmm14, %xmm3
    pxor	%xmm3, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$12, %xmm1
    pslld	$20, %xmm0
    por	%xmm1, %xmm0
    shufps	$237, %xmm4, %xmm4
    shufps	$215, %xmm5, %xmm5
    movaps	%xmm5, %xmm7
    movaps	%xmm5, %xmm2
    unpcklps	%xmm4, %xmm7
    paddd	%xmm12, %xmm7
    paddd	%xmm0, %xmm7
    pxor	%xmm7, %xmm14
    movdqa	%xmm14, %xmm1
    psrld	$8, %xmm1
    pslld	$24, %xmm14
    por	%xmm1, %xmm14
    paddd	%xmm14, %xmm3
    pxor	%xmm3, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$7, %xmm1
    pslld	$25, %xmm0
    por	%xmm1, %xmm0
    movaps	%xmm8, %xmm12
    shufps	$61, %xmm9, %xmm12
    shufps	$179, %xmm15, %xmm9
    shufps	$255, -104(%rsp), %xmm15
    movaps	%xmm11, %xmm4
    shufps	$46, %xmm15, %xmm4
    pshufd	$147, %xmm7, %xmm15
    pshufd	$78, %xmm14, %xmm7
    shufps	$120, %xmm4, %xmm4
    paddd	%xmm4, %xmm15
    paddd	%xmm0, %xmm15
    pxor	%xmm15, %xmm7
    movdqa	%xmm7, %xmm1
    psrld	$16, %xmm1
    pslld	$16, %xmm7
    por	%xmm1, %xmm7
    pshufd	$57, %xmm3, %xmm14
    paddd	%xmm7, %xmm14
    pxor	%xmm14, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$12, %xmm1
    pslld	$20, %xmm0
    por	%xmm1, %xmm0
    shufps	$235, %xmm6, %xmm6
    unpcklps	%xmm6, %xmm10
    pshufd	$30, %xmm10, %xmm3
    paddd	%xmm3, %xmm15
    paddd	%xmm0, %xmm15
    pxor	%xmm15, %xmm7
    movdqa	%xmm7, %xmm1
    psrld	$8, %xmm1
    pslld	$24, %xmm7
    por	%xmm1, %xmm7
    paddd	%xmm7, %xmm14
    pxor	%xmm14, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$7, %xmm1
    pslld	$25, %xmm0
    por	%xmm1, %xmm0
    pshufd	$57, %xmm15, %xmm1
    shufps	$120, %xmm12, %xmm12
    paddd	%xmm1, %xmm12
    pshufd	$78, %xmm7, %xmm1
    paddd	%xmm0, %xmm12
    pxor	%xmm12, %xmm1
    movdqa	%xmm1, %xmm5
    psrld	$16, %xmm5
    pslld	$16, %xmm1
    por	%xmm5, %xmm1
    pshufd	$147, %xmm14, %xmm7
    paddd	%xmm1, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm0
    por	%xmm5, %xmm0
    pshufd	$215, %xmm13, %xmm5
    movdqa	%xmm5, %xmm13
    punpckldq	-88(%rsp), %xmm13
    paddd	%xmm12, %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm1
    movdqa	%xmm1, %xmm6
    psrld	$8, %xmm6
    pslld	$24, %xmm1
    por	%xmm6, %xmm1
    paddd	%xmm1, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm6
    psrld	$7, %xmm6
    pslld	$25, %xmm0
    por	%xmm6, %xmm0
    movaps	%xmm11, %xmm14
    pshufd	$147, %xmm13, %xmm12
    pshufd	$78, %xmm1, %xmm6
    pshufd	$57, %xmm7, %xmm7
    punpcklqdq	%xmm2, %xmm3
    shufps	$59, %xmm10, %xmm14
    shufps	$136, %xmm14, %xmm3
    paddd	%xmm3, %xmm12
    paddd	%xmm0, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm1
    psrld	$16, %xmm1
    pslld	$16, %xmm6
    por	%xmm1, %xmm6
    paddd	%xmm6, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$12, %xmm1
    pslld	$20, %xmm0
    por	%xmm1, %xmm0
    punpckhdq	-120(%rsp), %xmm2
    punpckldq	%xmm2, %xmm4
    pshufd	$30, %xmm4, %xmm2
    paddd	%xmm2, %xmm12
    paddd	%xmm0, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm1
    psrld	$8, %xmm1
    pslld	$24, %xmm6
    por	%xmm1, %xmm6
    paddd	%xmm6, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$7, %xmm1
    pslld	$25, %xmm0
    por	%xmm1, %xmm0
    pshufd	$78, %xmm6, %xmm6
    pshufd	$147, %xmm7, %xmm7
    pshufd	$57, %xmm12, %xmm1
    shufps	$120, %xmm9, %xmm9
    paddd	%xmm1, %xmm9
    paddd	%xmm0, %xmm9
    pxor	%xmm9, %xmm6
    movdqa	%xmm6, %xmm1
    psrld	$16, %xmm1
    pslld	$16, %xmm6
    por	%xmm1, %xmm6
    paddd	%xmm6, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$12, %xmm1
    pslld	$20, %xmm0
    por	%xmm1, %xmm0
    pshufd	$155, %xmm11, %xmm1
    shufps	$231, %xmm8, %xmm8
    unpcklps	%xmm1, %xmm8
    paddd	%xmm9, %xmm8
    paddd	%xmm0, %xmm8
    pxor	%xmm8, %xmm6
    movdqa	%xmm6, %xmm1
    psrld	$8, %xmm1
    pslld	$24, %xmm6
    por	%xmm1, %xmm6
    paddd	%xmm6, %xmm7
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$7, %xmm1
    pslld	$25, %xmm0
    por	%xmm1, %xmm0
    punpcklqdq	%xmm5, %xmm2
    shufps	$255, %xmm4, %xmm10
    shufps	$136, %xmm10, %xmm2
    pshufd	$147, %xmm8, %xmm5
    pshufd	$78, %xmm6, %xmm4
    pshufd	$57, %xmm7, %xmm1
    paddd	%xmm5, %xmm2
    paddd	%xmm0, %xmm2
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm5
    psrld	$16, %xmm5
    pslld	$16, %xmm4
    por	%xmm5, %xmm4
    paddd	%xmm4, %xmm1
    pxor	%xmm1, %xmm0
    movdqa	%xmm0, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm0
    por	%xmm5, %xmm0
    movdqa	-56(%rsp), %xmm5
    punpckldq	-24(%rsp), %xmm5
    punpckldq	%xmm5, %xmm3
    pshufd	$30, %xmm3, %xmm3
    paddd	%xmm2, %xmm3
    paddd	%xmm0, %xmm3
    pxor	%xmm3, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm4, %xmm1
    pxor	%xmm1, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    pshufd	$78, %xmm4, %xmm2
    pxor	%xmm0, %xmm2
    pshufd	$57, %xmm3, %xmm0
    pshufd	$147, %xmm1, %xmm1
    pxor	%xmm0, %xmm1
    movdqu	%xmm1, (%rdi)
    movdqu	%xmm2, 16(%rdi)
    retq
.Lfunc_end5:
    .size	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place, .Lfunc_end5-_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    .cfi_endproc

    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0
.LCPI6_0:
    .byte	2
    .byte	3
    .byte	0
    .byte	1
    .byte	6
    .byte	7
    .byte	4
    .byte	5
    .byte	10
    .byte	11
    .byte	8
    .byte	9
    .byte	14
    .byte	15
    .byte	12
    .byte	13
.LCPI6_1:
    .long	1779033703
    .long	3144134277
    .long	1013904242
    .long	2773480762
.LCPI6_2:
    .byte	1
    .byte	2
    .byte	3
    .byte	0
    .byte	5
    .byte	6
    .byte	7
    .byte	4
    .byte	9
    .byte	10
    .byte	11
    .byte	8
    .byte	13
    .byte	14
    .byte	15
    .byte	12
.LCPI6_3:
    .byte	10
    .byte	11
    .byte	8
    .byte	9
    .byte	14
    .byte	15
    .byte	12
    .byte	13
    .byte	2
    .byte	3
    .byte	0
    .byte	1
    .byte	6
    .byte	7
    .byte	4
    .byte	5
    .section	.text._RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place,@function
_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place:
.Lfunc_begin6:
    .cfi_startproc
    movdqu	(%rdi), %xmm2
    movdqu	16(%rdi), %xmm0
    movzbl	%dl, %eax
    movzbl	%r8b, %edx
    movq	%rcx, %xmm1
    pinsrd	$2, %eax, %xmm1
    pinsrd	$3, %edx, %xmm1
    movups	(%rsi), %xmm3
    movups	16(%rsi), %xmm5
    movups	32(%rsi), %xmm8
    movups	48(%rsi), %xmm15
    movaps	%xmm3, %xmm12
    movaps	%xmm3, %xmm6
    movaps	%xmm3, -24(%rsp)
    shufps	$136, %xmm5, %xmm12
    movaps	%xmm5, -56(%rsp)
    paddd	%xmm0, %xmm2
    paddd	%xmm12, %xmm2
    pxor	%xmm2, %xmm1
    movdqa	.LCPI6_0(%rip), %xmm9
    pshufb	%xmm9, %xmm1
    movdqa	.LCPI6_1(%rip), %xmm3
    paddd	%xmm1, %xmm3
    pxor	%xmm3, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$12, %xmm4
    pslld	$20, %xmm0
    por	%xmm4, %xmm0
    movaps	%xmm6, %xmm4
    shufps	$221, %xmm5, %xmm4
    paddd	%xmm4, %xmm2
    movaps	%xmm4, %xmm5
    paddd	%xmm0, %xmm2
    movdqa	.LCPI6_2(%rip), %xmm6
    movdqa	%xmm2, %xmm4
    pshufb	%xmm6, %xmm4
    pshufb	%xmm6, %xmm1
    pxor	%xmm4, %xmm1
    paddd	%xmm1, %xmm3
    pxor	%xmm3, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm0
    por	%xmm4, %xmm0
    pshufd	$57, %xmm3, %xmm11
    movaps	%xmm8, %xmm14
    shufps	$136, %xmm15, %xmm14
    paddd	%xmm14, %xmm2
    pshufd	$147, %xmm2, %xmm4
    paddd	%xmm0, %xmm4
    movdqa	%xmm4, %xmm2
    pshufb	%xmm9, %xmm2
    movdqa	.LCPI6_3(%rip), %xmm13
    pshufb	%xmm13, %xmm1
    pxor	%xmm2, %xmm1
    paddd	%xmm1, %xmm11
    pxor	%xmm11, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    movaps	%xmm8, %xmm10
    movaps	%xmm8, %xmm7
    movaps	%xmm15, %xmm6
    movaps	%xmm15, -72(%rsp)
    shufps	$125, %xmm15, %xmm10
    movaps	%xmm10, %xmm3
    shufps	$210, %xmm10, %xmm3
    paddd	%xmm3, %xmm4
    paddd	%xmm0, %xmm4
    movdqa	%xmm4, %xmm2
    movdqa	.LCPI6_2(%rip), %xmm8
    pshufb	%xmm8, %xmm2
    pshufb	%xmm8, %xmm1
    pxor	%xmm2, %xmm1
    paddd	%xmm1, %xmm11
    pxor	%xmm11, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    movaps	%xmm12, %xmm2
    shufps	$214, %xmm5, %xmm2
    movaps	%xmm5, -40(%rsp)
    paddd	%xmm2, %xmm4
    pshufd	$57, %xmm4, %xmm4
    paddd	%xmm0, %xmm4
    movdqa	%xmm4, %xmm8
    pshufb	%xmm9, %xmm8
    pshufb	%xmm13, %xmm1
    pxor	%xmm8, %xmm1
    pshufd	$147, %xmm11, %xmm15
    paddd	%xmm1, %xmm15
    pxor	%xmm15, %xmm0
    movdqa	%xmm0, %xmm8
    psrld	$12, %xmm8
    pslld	$20, %xmm0
    por	%xmm8, %xmm0
    movaps	%xmm7, %xmm11
    shufps	$104, %xmm6, %xmm11
    movaps	%xmm12, %xmm13
    shufps	$211, %xmm11, %xmm13
    shufps	$216, %xmm13, %xmm13
    paddd	%xmm13, %xmm4
    paddd	%xmm0, %xmm4
    pshufd	$147, %xmm4, %xmm8
    movdqa	.LCPI6_2(%rip), %xmm6
    pshufb	%xmm6, %xmm4
    pshufb	%xmm6, %xmm1
    pxor	%xmm4, %xmm1
    paddd	%xmm1, %xmm15
    pxor	%xmm15, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm0
    por	%xmm4, %xmm0
    movlhps	%xmm5, %xmm3
    pshufd	$104, %xmm3, %xmm5
    movdqa	%xmm5, %xmm4
    pblendw	$48, %xmm14, %xmm4
    paddd	%xmm8, %xmm4
    paddd	%xmm0, %xmm4
    movdqa	%xmm4, %xmm8
    movdqa	.LCPI6_0(%rip), %xmm9
    pshufb	%xmm9, %xmm8
    movdqa	.LCPI6_3(%rip), %xmm6
    pshufb	%xmm6, %xmm1
    pxor	%xmm8, %xmm1
    pshufd	$57, %xmm15, %xmm15
    paddd	%xmm1, %xmm15
    pxor	%xmm15, %xmm0
    movdqa	%xmm0, %xmm8
    psrld	$12, %xmm8
    pslld	$20, %xmm0
    por	%xmm8, %xmm0
    movaps	%xmm7, %xmm8
    blendps	$3, -56(%rsp), %xmm8
    shufps	$124, %xmm8, %xmm14
    shufps	$120, %xmm14, %xmm14
    paddd	%xmm14, %xmm4
    paddd	%xmm0, %xmm4
    pshufd	$57, %xmm4, %xmm8
    movdqa	.LCPI6_2(%rip), %xmm3
    pshufb	%xmm3, %xmm4
    pshufb	%xmm3, %xmm1
    pxor	%xmm4, %xmm1
    paddd	%xmm1, %xmm15
    pxor	%xmm15, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm0
    por	%xmm4, %xmm0
    movhlps	%xmm2, %xmm2
    movaps	%xmm7, %xmm4
    movaps	-72(%rsp), %xmm3
    shufps	$88, %xmm3, %xmm4
    blendps	$9, %xmm2, %xmm4
    paddd	%xmm8, %xmm4
    paddd	%xmm0, %xmm4
    movdqa	%xmm4, %xmm2
    pshufb	%xmm9, %xmm2
    pshufb	%xmm6, %xmm1
    pxor	%xmm2, %xmm1
    pshufd	$147, %xmm15, %xmm2
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm8
    psrld	$12, %xmm8
    pslld	$20, %xmm0
    por	%xmm8, %xmm0
    shufps	$134, %xmm3, %xmm12
    movaps	%xmm12, %xmm15
    shufps	$216, %xmm12, %xmm15
    paddd	%xmm15, %xmm4
    paddd	%xmm0, %xmm4
    pshufd	$147, %xmm4, %xmm3
    movdqa	.LCPI6_2(%rip), %xmm6
    pshufb	%xmm6, %xmm4
    pshufb	%xmm6, %xmm1
    pxor	%xmm4, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm0
    por	%xmm4, %xmm0
    punpcklqdq	%xmm13, %xmm14
    pshufd	$104, %xmm14, %xmm6
    movdqa	%xmm6, %xmm8
    insertps	$96, %xmm7, %xmm8
    movaps	%xmm7, %xmm9
    paddd	%xmm3, %xmm8
    paddd	%xmm0, %xmm8
    movdqa	%xmm8, %xmm3
    movdqa	.LCPI6_0(%rip), %xmm7
    pshufb	%xmm7, %xmm3
    pshufb	.LCPI6_3(%rip), %xmm1
    pxor	%xmm3, %xmm1
    pshufd	$57, %xmm2, %xmm2
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm3
    psrld	$12, %xmm3
    pslld	$20, %xmm0
    por	%xmm3, %xmm0
    movdqa	%xmm13, %xmm3
    movdqa	-40(%rsp), %xmm4
    punpckhdq	%xmm4, %xmm3
    punpckldq	%xmm3, %xmm5
    pshufd	$30, %xmm5, %xmm14
    paddd	%xmm14, %xmm8
    paddd	%xmm0, %xmm8
    pshufd	$57, %xmm8, %xmm3
    movdqa	.LCPI6_2(%rip), %xmm5
    pshufb	%xmm5, %xmm8
    pshufb	%xmm5, %xmm1
    pxor	%xmm8, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm5
    psrld	$7, %xmm5
    pslld	$25, %xmm0
    por	%xmm5, %xmm0
    movaps	%xmm9, %xmm8
    movaps	-72(%rsp), %xmm5
    shufps	$106, %xmm5, %xmm8
    movsldup	%xmm5, %xmm5
    blendps	$6, %xmm5, %xmm8
    paddd	%xmm3, %xmm8
    paddd	%xmm0, %xmm8
    movdqa	%xmm8, %xmm3
    pshufb	%xmm7, %xmm3
    movdqa	.LCPI6_3(%rip), %xmm7
    pshufb	%xmm7, %xmm1
    pxor	%xmm3, %xmm1
    pshufd	$147, %xmm2, %xmm2
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm3
    psrld	$12, %xmm3
    pslld	$20, %xmm0
    por	%xmm3, %xmm0
    shufps	$210, %xmm4, %xmm10
    movaps	%xmm10, %xmm3
    shufps	$39, %xmm10, %xmm3
    paddd	%xmm3, %xmm8
    paddd	%xmm0, %xmm8
    pshufd	$147, %xmm8, %xmm5
    movdqa	.LCPI6_2(%rip), %xmm4
    pshufb	%xmm4, %xmm8
    pshufb	%xmm4, %xmm1
    pxor	%xmm8, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm8
    psrld	$7, %xmm8
    pslld	$25, %xmm0
    por	%xmm8, %xmm0
    punpcklqdq	%xmm15, %xmm14
    pshufd	$104, %xmm14, %xmm14
    movdqa	%xmm14, %xmm8
    insertps	$224, %xmm9, %xmm8
    paddd	%xmm5, %xmm8
    paddd	%xmm0, %xmm8
    movdqa	%xmm8, %xmm5
    pshufb	.LCPI6_0(%rip), %xmm5
    pshufb	%xmm7, %xmm1
    pxor	%xmm5, %xmm1
    pshufd	$57, %xmm2, %xmm2
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm0
    por	%xmm5, %xmm0
    punpckhdq	%xmm13, %xmm15
    punpckldq	%xmm15, %xmm6
    pshufd	$30, %xmm6, %xmm13
    paddd	%xmm13, %xmm8
    paddd	%xmm0, %xmm8
    pshufd	$57, %xmm8, %xmm4
    movdqa	.LCPI6_2(%rip), %xmm7
    pshufb	%xmm7, %xmm8
    pshufb	%xmm7, %xmm1
    pxor	%xmm8, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm5
    psrld	$7, %xmm5
    pslld	$25, %xmm0
    por	%xmm5, %xmm0
    blendps	$3, %xmm10, %xmm12
    shufps	$198, %xmm12, %xmm12
    paddd	%xmm4, %xmm12
    paddd	%xmm0, %xmm12
    movdqa	%xmm12, %xmm4
    movdqa	.LCPI6_0(%rip), %xmm6
    pshufb	%xmm6, %xmm4
    pshufb	.LCPI6_3(%rip), %xmm1
    pxor	%xmm4, %xmm1
    pshufd	$147, %xmm2, %xmm4
    paddd	%xmm1, %xmm4
    pxor	%xmm4, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    shufps	$231, %xmm11, %xmm11
    movaps	%xmm9, %xmm2
    shufps	$227, %xmm9, %xmm2
    unpcklps	%xmm2, %xmm11
    paddd	%xmm11, %xmm12
    paddd	%xmm0, %xmm12
    pshufd	$147, %xmm12, %xmm2
    pshufb	%xmm7, %xmm12
    pshufb	%xmm7, %xmm1
    pxor	%xmm12, %xmm1
    paddd	%xmm1, %xmm4
    pxor	%xmm4, %xmm0
    movdqa	%xmm0, %xmm5
    psrld	$7, %xmm5
    pslld	$25, %xmm0
    por	%xmm5, %xmm0
    punpcklqdq	%xmm3, %xmm13
    pshufd	$104, %xmm13, %xmm12
    movdqa	%xmm12, %xmm3
    movaps	-56(%rsp), %xmm15
    insertps	$96, %xmm15, %xmm3
    paddd	%xmm2, %xmm3
    paddd	%xmm0, %xmm3
    movdqa	%xmm3, %xmm2
    pshufb	%xmm6, %xmm2
    movdqa	.LCPI6_3(%rip), %xmm8
    pshufb	%xmm8, %xmm1
    pxor	%xmm2, %xmm1
    pshufd	$57, %xmm4, %xmm2
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$12, %xmm4
    pslld	$20, %xmm0
    por	%xmm4, %xmm0
    movaps	-24(%rsp), %xmm6
    movaps	%xmm6, %xmm4
    shufps	$75, %xmm4, %xmm4
    punpckldq	%xmm4, %xmm14
    shufps	$30, %xmm14, %xmm14
    paddd	%xmm14, %xmm3
    paddd	%xmm0, %xmm3
    pshufd	$57, %xmm3, %xmm4
    pshufb	%xmm7, %xmm3
    pshufb	%xmm7, %xmm1
    pxor	%xmm3, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm3
    psrld	$7, %xmm3
    pslld	$25, %xmm0
    por	%xmm3, %xmm0
    movaps	%xmm9, %xmm5
    shufps	$15, %xmm9, %xmm5
    movaps	%xmm9, %xmm3
    movaps	-72(%rsp), %xmm13
    shufps	$229, %xmm13, %xmm3
    blendps	$6, %xmm5, %xmm3
    paddd	%xmm4, %xmm3
    paddd	%xmm0, %xmm3
    movdqa	%xmm3, %xmm4
    movdqa	.LCPI6_0(%rip), %xmm7
    pshufb	%xmm7, %xmm4
    pshufb	%xmm8, %xmm1
    pxor	%xmm4, %xmm1
    pshufd	$147, %xmm2, %xmm2
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$12, %xmm4
    pslld	$20, %xmm0
    por	%xmm4, %xmm0
    movaps	%xmm13, %xmm8
    shufps	$226, %xmm8, %xmm8
    movaps	%xmm6, %xmm5
    movaps	%xmm6, %xmm4
    insertps	$76, %xmm15, %xmm4
    unpcklps	%xmm4, %xmm8
    paddd	%xmm8, %xmm3
    paddd	%xmm0, %xmm3
    pshufd	$147, %xmm3, %xmm4
    movdqa	.LCPI6_2(%rip), %xmm6
    pshufb	%xmm6, %xmm3
    pshufb	%xmm6, %xmm1
    pxor	%xmm3, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm3
    psrld	$7, %xmm3
    pslld	$25, %xmm0
    por	%xmm3, %xmm0
    punpcklqdq	%xmm11, %xmm14
    pshufd	$104, %xmm14, %xmm11
    movdqa	%xmm11, %xmm15
    insertps	$32, %xmm5, %xmm15
    paddd	%xmm4, %xmm15
    paddd	%xmm0, %xmm15
    movdqa	%xmm15, %xmm3
    pshufb	%xmm7, %xmm3
    pshufb	.LCPI6_3(%rip), %xmm1
    pxor	%xmm3, %xmm1
    pshufd	$57, %xmm2, %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    movaps	-40(%rsp), %xmm2
    insertps	$140, %xmm9, %xmm2
    insertps	$144, %xmm9, %xmm13
    punpckldq	%xmm2, %xmm12
    shufps	$30, %xmm12, %xmm12
    paddd	%xmm12, %xmm15
    paddd	%xmm0, %xmm15
    pshufd	$57, %xmm15, %xmm2
    movdqa	.LCPI6_2(%rip), %xmm7
    pshufb	%xmm7, %xmm15
    pshufb	%xmm7, %xmm1
    pxor	%xmm15, %xmm1
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm0
    movdqa	%xmm0, %xmm3
    psrld	$7, %xmm3
    pslld	$25, %xmm0
    por	%xmm3, %xmm0
    movaps	%xmm5, %xmm3
    movaps	-56(%rsp), %xmm4
    insertps	$156, %xmm4, %xmm3
    shufps	$85, %xmm5, %xmm4
    shufps	$47, %xmm9, %xmm9
    blendps	$6, %xmm4, %xmm9
    paddd	%xmm2, %xmm9
    unpcklps	%xmm3, %xmm10
    pshufd	$147, %xmm14, %xmm2
    paddd	%xmm0, %xmm9
    paddd	%xmm9, %xmm10
    movdqa	%xmm9, %xmm6
    movdqa	.LCPI6_0(%rip), %xmm9
    pshufb	%xmm9, %xmm6
    movdqa	.LCPI6_3(%rip), %xmm14
    pshufb	%xmm14, %xmm1
    pxor	%xmm6, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm3
    psrld	$12, %xmm3
    pslld	$20, %xmm0
    por	%xmm3, %xmm0
    paddd	%xmm0, %xmm10
    pshufd	$147, %xmm10, %xmm3
    pshufb	%xmm7, %xmm10
    pshufb	%xmm7, %xmm1
    pxor	%xmm10, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm0
    por	%xmm4, %xmm0
    punpcklqdq	%xmm8, %xmm12
    pshufd	$104, %xmm12, %xmm4
    pblendw	$48, %xmm5, %xmm4
    paddd	%xmm3, %xmm4
    punpckldq	%xmm13, %xmm11
    paddd	%xmm0, %xmm4
    shufps	$30, %xmm11, %xmm11
    paddd	%xmm4, %xmm11
    pshufb	%xmm9, %xmm4
    pshufb	%xmm14, %xmm1
    pshufd	$57, %xmm2, %xmm2
    pxor	%xmm4, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm3
    psrld	$12, %xmm3
    pslld	$20, %xmm0
    por	%xmm3, %xmm0
    paddd	%xmm0, %xmm11
    pshufd	$57, %xmm11, %xmm3
    pshufb	%xmm7, %xmm11
    pshufb	%xmm7, %xmm1
    pxor	%xmm11, %xmm1
    paddd	%xmm1, %xmm2
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm0
    por	%xmm4, %xmm0
    pshufd	$78, %xmm1, %xmm1
    pxor	%xmm0, %xmm1
    pshufd	$147, %xmm2, %xmm0
    pxor	%xmm3, %xmm0
    movdqu	%xmm0, (%rdi)
    movdqu	%xmm1, 16(%rdi)
    retq
.Lfunc_end6:
    .size	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place, .Lfunc_end6-_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    .cfi_endproc

    .section	.text.unlikely._RNvNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx28init_get10init_inner,"ax",@progbits
    .p2align	4
    .type	_RNvNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx28init_get10init_inner,@function
_RNvNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx28init_get10init_inner:
.Lfunc_begin7:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %rbp, -16
    xorl	%esi, %esi
    xorl	%ecx, %ecx
    movl	$1, %eax
    #APP

    movq	%rbx, %rdi
    cpuid
    xchgq	%rbx, %rdi

    #NO_APP
    movl	%ecx, %ebx
    movl	%ecx, %edi
    notl	%edi
    xorl	%ecx, %ecx
    movl	$7, %eax
    #APP

    movq	%rbx, %rbp
    cpuid
    xchgq	%rbx, %rbp

    #NO_APP
    movl	$7, %eax
    movl	$1, %ecx
    #APP

    movq	%rbx, %r8
    cpuid
    xchgq	%rbx, %r8

    #NO_APP
    testl	$201326592, %edi
    jne	.LBB7_2
    callq	_RNvNtNtNtCs8uuN1nrGffB_4core9core_arch3x865xsave7__xgetbv
    notl	%eax
    testb	$6, %al
    sete	%sil
.LBB7_2:
    shrb	$5, %bpl
    andb	%sil, %bpl
    shrl	$28, %ebx
    andb	%bpl, %bl
    movb	%bl, _RNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx27STORAGE.0(%rip)
    movl	%ebx, %eax
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end7:
    .size	_RNvNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx28init_get10init_inner, .Lfunc_end7-_RNvNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx28init_get10init_inner
    .cfi_endproc

    .section	.text._RINvCs20BMoXMH99Z_6blake331compress_subtree_to_parent_nodeNtNtB2_4join10SerialJoinEB2_,"ax",@progbits
    .p2align	4
    .type	_RINvCs20BMoXMH99Z_6blake331compress_subtree_to_parent_nodeNtNtB2_4join10SerialJoinEB2_,@function
_RINvCs20BMoXMH99Z_6blake331compress_subtree_to_parent_nodeNtNtB2_4join10SerialJoinEB2_:
.Lfunc_begin8:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    subq	$408, %rsp
    .cfi_def_cfa_offset 464
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movl	%r9d, %r15d
    movq	%rcx, %r14
    movq	%rdi, 8(%rsp)
    movzbl	464(%rsp), %eax
    xorps	%xmm0, %xmm0
    movaps	%xmm0, 256(%rsp)
    movaps	%xmm0, 240(%rsp)
    movaps	%xmm0, 224(%rsp)
    movaps	%xmm0, 208(%rsp)
    movaps	%xmm0, 192(%rsp)
    movaps	%xmm0, 176(%rsp)
    movaps	%xmm0, 160(%rsp)
    movaps	%xmm0, 144(%rsp)
    movaps	%xmm0, 128(%rsp)
    movaps	%xmm0, 112(%rsp)
    movaps	%xmm0, 96(%rsp)
    movaps	%xmm0, 80(%rsp)
    movaps	%xmm0, 64(%rsp)
    movaps	%xmm0, 48(%rsp)
    movaps	%xmm0, 32(%rsp)
    movaps	%xmm0, 16(%rsp)
    leaq	16(%rsp), %r10
    movzbl	%al, %ebp
    movq	%rsi, %rdi
    movq	%rdx, %rsi
    movq	%rcx, %rdx
    movq	%r8, %rcx
    movl	%r9d, %r8d
    movl	%ebp, %r9d
    pushq	$256
    .cfi_adjust_cfa_offset 8
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    callq	_RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    xorps	%xmm0, %xmm0
    movaps	%xmm0, 384(%rsp)
    movaps	%xmm0, 368(%rsp)
    movaps	%xmm0, 352(%rsp)
    movaps	%xmm0, 336(%rsp)
    movaps	%xmm0, 320(%rsp)
    movaps	%xmm0, 304(%rsp)
    movaps	%xmm0, 288(%rsp)
    movaps	%xmm0, 272(%rsp)
    cmpq	$3, %rax
    jb	.LBB8_8
    movq	%rax, %r13
    movzbl	%r15b, %r15d
    leaq	16(%rsp), %r12
    leaq	272(%rsp), %rbx
    .p2align	4
.LBB8_2:
    movq	%r13, %rsi
    shlq	$5, %rsi
    cmpq	$9, %r13
    jae	.LBB8_5
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	%r12, %rdi
    movq	%r14, %rdx
    movl	%r15d, %ecx
    movl	%ebp, %r8d
    movq	%rbx, %r9
    pushq	$128
    .cfi_adjust_cfa_offset 8
    callq	_RNvCs20BMoXMH99Z_6blake325compress_parents_parallel
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    movq	%rax, %r13
    movl	%r13d, %edx
    shll	$5, %edx
    cmpq	$9, %rax
    jae	.LBB8_4
    cmpl	$5, %r13d
    jae	.LBB8_9
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	*asmr_private_memcpy@GOTPCREL(%rip)
    cmpl	$2, %r13d
    ja	.LBB8_2
.LBB8_8:
    movaps	16(%rsp), %xmm0
    movaps	32(%rsp), %xmm1
    movaps	48(%rsp), %xmm2
    movaps	64(%rsp), %xmm3
    movq	8(%rsp), %rax
    movups	%xmm3, 48(%rax)
    movups	%xmm2, 32(%rax)
    movups	%xmm1, 16(%rax)
    movups	%xmm0, (%rax)
    addq	$408, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.LBB8_4:
    .cfi_def_cfa_offset 464
    movq	%rdx, %rsi
.LBB8_5:
    movl	$256, %edx
    xorl	%edi, %edi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB8_9:
    movq	%rdx, %rsi
    movl	$128, %edx
    xorl	%edi, %edi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.Lfunc_end8:
    .size	_RINvCs20BMoXMH99Z_6blake331compress_subtree_to_parent_nodeNtNtB2_4join10SerialJoinEB2_, .Lfunc_end8-_RINvCs20BMoXMH99Z_6blake331compress_subtree_to_parent_nodeNtNtB2_4join10SerialJoinEB2_
    .cfi_endproc

    .section	.text._RNvMsc_Cs20BMoXMH99Z_6blake3NtB5_10ChunkState6update,"ax",@progbits
    .p2align	4
    .type	_RNvMsc_Cs20BMoXMH99Z_6blake3NtB5_10ChunkState6update,@function
_RNvMsc_Cs20BMoXMH99Z_6blake3NtB5_10ChunkState6update:
.Lfunc_begin9:
    .cfi_startproc
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rsi, %r14
    movq	%rdi, %rbx
    movzbl	104(%rdi), %edi
    testq	%rdi, %rdi
    je	.LBB9_4
    cmpb	$65, %dil
    jae	.LBB9_19
    movl	$64, %r12d
    subq	%rdi, %r12
    cmpq	%r15, %r12
    cmovaeq	%r15, %r12
    addq	%rbx, %rdi
    movq	%r14, %rsi
    movq	%r12, %rdx
    callq	*asmr_private_memcpy@GOTPCREL(%rip)
    movzbl	104(%rbx), %eax
    addb	%r12b, %al
    movb	%al, 104(%rbx)
    addq	%r12, %r14
    subq	%r12, %r15
    je	.LBB9_3
    cmpb	$0, 105(%rbx)
    sete	%al
    orb	106(%rbx), %al
    leaq	64(%rbx), %rdi
    movq	96(%rbx), %rcx
    movzbl	107(%rbx), %edx
    leal	-2(%rdx), %esi
    movzbl	%al, %r8d
    cmpl	$2, %esi
    jae	.LBB9_10
    movq	%rbx, %rsi
    movl	$64, %edx
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    jmp	.LBB9_14
.LBB9_3:
    xorl	%r15d, %r15d
    jmp	.LBB9_17
.LBB9_10:
    movq	%rbx, %rsi
    cmpl	$1, %edx
    jne	.LBB9_11
    movl	$64, %edx
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    jmp	.LBB9_14
.LBB9_11:
    movl	$64, %edx
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
.LBB9_14:
    movb	$0, 104(%rbx)
    xorps	%xmm0, %xmm0
    movaps	%xmm0, (%rbx)
    movaps	%xmm0, 16(%rbx)
    movaps	%xmm0, 32(%rbx)
    movaps	%xmm0, 48(%rbx)
    incb	105(%rbx)
.LBB9_4:
    cmpq	$65, %r15
    jb	.LBB9_16
    leaq	64(%rbx), %r12
    movzbl	107(%rbx), %ecx
    movzbl	105(%rbx), %eax
    leal	-2(%rcx), %edx
    cmpl	$2, %edx
    jae	.LBB9_6
    .p2align	4
.LBB9_8:
    testb	%al, %al
    sete	%al
    orb	106(%rbx), %al
    movq	96(%rbx), %rcx
    movzbl	%al, %r8d
    movq	%r12, %rdi
    movq	%r14, %rsi
    movl	$64, %edx
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    movzbl	105(%rbx), %eax
    incb	%al
    movb	%al, 105(%rbx)
    addq	$-64, %r15
    addq	$64, %r14
    cmpq	$64, %r15
    ja	.LBB9_8
    jmp	.LBB9_16
.LBB9_6:
    testl	%ecx, %ecx
    jne	.LBB9_15
    .p2align	4
.LBB9_7:
    testb	%al, %al
    sete	%al
    orb	106(%rbx), %al
    movq	96(%rbx), %rcx
    movzbl	%al, %r8d
    movq	%r12, %rdi
    movq	%r14, %rsi
    movl	$64, %edx
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    movzbl	105(%rbx), %eax
    incb	%al
    movb	%al, 105(%rbx)
    addq	$-64, %r15
    addq	$64, %r14
    cmpq	$64, %r15
    ja	.LBB9_7
    jmp	.LBB9_16
    .p2align	4
.LBB9_15:
    testb	%al, %al
    sete	%al
    orb	106(%rbx), %al
    movq	96(%rbx), %rcx
    movzbl	%al, %r8d
    movq	%r12, %rdi
    movq	%r14, %rsi
    movl	$64, %edx
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    movzbl	105(%rbx), %eax
    incb	%al
    movb	%al, 105(%rbx)
    addq	$-64, %r15
    addq	$64, %r14
    cmpq	$64, %r15
    ja	.LBB9_15
.LBB9_16:
    movzbl	104(%rbx), %eax
.LBB9_17:
    movzbl	%al, %edi
    cmpb	$65, %dil
    jae	.LBB9_19
    movl	$64, %r12d
    subq	%rdi, %r12
    cmpq	%r15, %r12
    cmovaeq	%r15, %r12
    addq	%rbx, %rdi
    movq	%r14, %rsi
    movq	%r12, %rdx
    callq	*asmr_private_memcpy@GOTPCREL(%rip)
    addb	%r12b, 104(%rbx)
    movq	%rbx, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r12
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.LBB9_19:
    .cfi_def_cfa_offset 48
    movl	$64, %esi
    movl	$64, %edx
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.Lfunc_end9:
    .size	_RNvMsc_Cs20BMoXMH99Z_6blake3NtB5_10ChunkState6update, .Lfunc_end9-_RNvMsc_Cs20BMoXMH99Z_6blake3NtB5_10ChunkState6update
    .cfi_endproc

    .section	.text._RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_,"ax",@progbits
    .p2align	4
    .type	_RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_,@function
_RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_:
.Lfunc_begin10:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    andq	$-64, %rsp
    subq	$960, %rsp
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	%rcx, %r11
    movq	%rdx, %r14
    movq	%rsi, %r13
    movq	24(%rbp), %r10
    movzbl	%r9b, %edx
    leaq	.Lswitch.table._RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_(%rip), %rax
    movzwl	(%rax,%rdx,2), %eax
    cmpq	%rax, %rsi
    movl	%r8d, 36(%rsp)
    movq	%rdi, 80(%rsp)
    movq	%rcx, 72(%rsp)
    jbe	.LBB10_4
    movq	%rdx, 40(%rsp)
    movq	%r14, 64(%rsp)
    leaq	1(%r13), %rax
    shrq	%rax
    decq	%rax
    movl	$127, %r12d
    bsrq	%rax, %r12
    xorq	$63, %r12
    movl	%r12d, %ecx
    negb	%cl
    movl	$1, %r15d
    shlq	%cl, %r15
    subq	%r15, %r13
    jb	.LBB10_57
    leaq	(%rdi,%r15), %r14
    movq	%r15, %rbx
    shrq	$10, %rbx
    addq	%r11, %rbx
    leaq	384(%rsp), %rdi
    movl	$512, %edx
    xorl	%esi, %esi
    callq	*asmr_private_memset@GOTPCREL(%rip)
    cmpl	$54, %r12d
    movq	%r13, 88(%rsp)
    movq	%r14, 56(%rsp)
    movq	%rbx, 96(%rsp)
    jne	.LBB10_45
    leaq	416(%rsp), %rax
    movq	%rax, 48(%rsp)
    movl	$32, %eax
    movq	80(%rsp), %rdi
    movq	72(%rsp), %rcx
    movl	36(%rsp), %edx
    leaq	384(%rsp), %r10
    jmp	.LBB10_48
.LBB10_4:
    movl	%r13d, %r15d
    andl	$15360, %r15d
    je	.LBB10_5
    movq	%rdi, 320(%rsp)
    cmpl	$1024, %r15d
    jne	.LBB10_27
    movl	$1, %ecx
    jmp	.LBB10_8
.LBB10_45:
    movq	40(%rsp), %rcx
    leal	-1(%rcx), %eax
    cmpl	$2, %eax
    movl	36(%rsp), %edx
    jae	.LBB10_46
    leaq	512(%rsp), %rax
    movq	%rax, 48(%rsp)
    movl	$128, %eax
    movq	80(%rsp), %rdi
    movq	72(%rsp), %rcx
    leaq	384(%rsp), %r10
    jmp	.LBB10_48
.LBB10_5:
    xorl	%eax, %eax
    xorl	%ecx, %ecx
    jmp	.LBB10_9
.LBB10_27:
    leaq	1024(%rdi), %rax
    movq	%rax, 328(%rsp)
    cmpl	$2048, %r15d
    jne	.LBB10_29
    movl	$2, %ecx
    jmp	.LBB10_8
.LBB10_46:
    cmpl	$3, %ecx
    movq	80(%rsp), %rdi
    movq	72(%rsp), %rcx
    leaq	384(%rsp), %r10
    jne	.LBB10_47
    leaq	640(%rsp), %rax
    movq	%rax, 48(%rsp)
    movl	$256, %eax
    jmp	.LBB10_48
.LBB10_29:
    leaq	2048(%rdi), %rax
    movq	%rax, 336(%rsp)
    cmpl	$3072, %r15d
    jne	.LBB10_31
    movl	$3, %ecx
.LBB10_8:
    xorl	%eax, %eax
.LBB10_9:
    andl	$1023, %r13d
    leaq	320(%rsp), %r12
    movl	%ecx, 312(%rsp)
    movl	%ecx, %esi
    leaq	.LJTI10_0(%rip), %rcx
    movslq	(%rcx,%rdx,4), %rdx
    addq	%rcx, %rdx
    movq	%r13, 88(%rsp)
    movl	%r9d, 104(%rsp)
    movq	%rsi, 112(%rsp)
    movq	%r15, 120(%rsp)
    jmpq	*%rdx
.LBB10_10:
    shrq	$5, %r10
    cmpq	%r10, %rsi
    cmovbq	%rsi, %r10
    movq	%r10, 40(%rsp)
    testq	%r10, %r10
    movq	%r14, %rsi
    je	.LBB10_25
    movl	36(%rsp), %edx
    movl	%edx, %eax
    orb	$1, %al
    movl	%edx, %ecx
    orb	$2, %cl
    shlq	$3, 40(%rsp)
    xorl	%r13d, %r13d
    movzbl	%al, %eax
    movl	%eax, 56(%rsp)
    leaq	128(%rsp), %r14
    movzbl	%dl, %r12d
    movzbl	%cl, %eax
    movl	%eax, 48(%rsp)
    movq	72(%rsp), %rbx
    movq	%rsi, 64(%rsp)
    .p2align	4
.LBB10_12:
    movq	320(%rsp,%r13), %r15
    movups	(%rsi), %xmm0
    movups	16(%rsi), %xmm1
    movaps	%xmm1, 144(%rsp)
    movaps	%xmm0, 128(%rsp)
    movq	%r14, %rdi
    movq	%r15, %rsi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	56(%rsp), %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	64(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	128(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	192(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	256(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	320(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	384(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	448(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	512(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	576(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	640(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	704(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	768(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	832(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    leaq	896(%r15), %rsi
    movq	%r14, %rdi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	%r12d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    addq	$960, %r15
    movq	%r14, %rdi
    movq	%r15, %rsi
    movl	$64, %edx
    movq	%rbx, %rcx
    movl	48(%rsp), %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    movq	64(%rsp), %rsi
    movaps	128(%rsp), %xmm0
    movq	16(%rbp), %rax
    movups	%xmm0, (%rax,%r13,4)
    movaps	144(%rsp), %xmm0
    movups	%xmm0, 16(%rax,%r13,4)
    incq	%rbx
    addq	$8, %r13
    cmpq	%r13, 40(%rsp)
    jne	.LBB10_12
    jmp	.LBB10_25
.LBB10_22:
    subq	$8, %rsp
    movzbl	%r8b, %r8d
    movq	%r12, %rdi
    movq	%r14, %rdx
    movq	%r11, %rcx
    movq	16(%rbp), %r9
    pushq	%r10
    callq	_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj400_EB4_
    jmp	.LBB10_24
.LBB10_23:
    subq	$8, %rsp
    movzbl	%r8b, %r8d
    movq	%r12, %rdi
    movq	%r14, %rdx
    movq	%r11, %rcx
    movq	16(%rbp), %r9
    pushq	%r10
    callq	_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj400_EB4_
.LBB10_24:
    addq	$16, %rsp
    movq	%r14, %rsi
    jmp	.LBB10_25
.LBB10_13:
    cmpq	$127, %r10
    seta	%cl
    andb	%cl, %al
    cmpb	$1, %al
    jne	.LBB10_14
    movzbl	%r8b, %eax
    movl	%eax, 56(%rsp)
    movq	%rsi, %rbx
    movq	%r11, %r13
    movq	16(%rbp), %r11
    .p2align	4
.LBB10_19:
    movq	%r10, 40(%rsp)
    subq	$8, %rsp
    movl	$16, %esi
    movq	%r12, %rdi
    movq	%r14, %r15
    movq	%r14, %rdx
    movq	%r13, %rcx
    xorl	%r8d, %r8d
    movl	64(%rsp), %r9d
    pushq	%r11
    pushq	$2
    pushq	$1
    movq	%r11, %r14
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse25hash4
    movq	%r14, %r11
    movq	72(%rsp), %r10
    addq	$32, %rsp
    addq	$4, %r13
    addq	$-4, %rbx
    addq	$32, %r12
    addq	$-128, %r10
    subq	$-128, %r11
    cmpq	$4, %rbx
    jb	.LBB10_20
    cmpq	$127, %r10
    movq	%r15, %r14
    ja	.LBB10_19
    jmp	.LBB10_15
.LBB10_14:
    movq	16(%rbp), %rax
    movq	%r11, %r13
    movq	%rax, %r11
    movq	%rsi, %rbx
    jmp	.LBB10_15
.LBB10_47:
    leaq	448(%rsp), %rax
    movq	%rax, 48(%rsp)
    movl	$64, %eax
.LBB10_48:
    movl	$512, %r12d
    subq	%rax, %r12
    movzbl	%dl, %ebx
    movq	%r15, %rsi
    movq	64(%rsp), %r13
    movq	%r13, %rdx
    movl	%ebx, %r8d
    movq	40(%rsp), %r14
    movl	%r14d, %r9d
    pushq	%rax
    pushq	%r10
    callq	_RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_
    addq	$16, %rsp
    movq	%rax, %r15
    movq	56(%rsp), %rdi
    movq	88(%rsp), %rsi
    movq	%r13, %rdx
    movq	96(%rsp), %rcx
    movl	%ebx, %r8d
    movl	%r14d, %r9d
    pushq	%r12
    pushq	56(%rsp)
    callq	_RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_
    addq	$16, %rsp
    cmpq	$1, %r15
    jne	.LBB10_55
    movq	24(%rbp), %rdx
    cmpq	$63, %rdx
    jbe	.LBB10_50
    movups	384(%rsp), %xmm0
    movups	400(%rsp), %xmm1
    movups	416(%rsp), %xmm2
    movups	432(%rsp), %xmm3
    movq	16(%rbp), %rax
    movups	%xmm3, 48(%rax)
    movups	%xmm2, 32(%rax)
    movups	%xmm1, 16(%rax)
    movups	%xmm0, (%rax)
    movl	$2, %r14d
    jmp	.LBB10_54
.LBB10_55:
    addq	%r15, %rax
    movl	%eax, %esi
    shll	$5, %esi
    cmpq	$17, %rax
    movq	24(%rbp), %rax
    jae	.LBB10_60
    subq	$8, %rsp
    leaq	392(%rsp), %rdi
    movq	72(%rsp), %rdx
    movl	%ebx, %ecx
    movq	48(%rsp), %r8
    movq	16(%rbp), %r9
    pushq	%rax
    callq	_RNvCs20BMoXMH99Z_6blake325compress_parents_parallel
    addq	$16, %rsp
    movq	%rax, %r14
    jmp	.LBB10_54
.LBB10_31:
    leaq	3072(%rdi), %rax
    movq	%rax, 344(%rsp)
    movl	$4, %ecx
    movb	$1, %al
    cmpl	$4096, %r15d
    je	.LBB10_9
    leaq	4096(%rdi), %rcx
    movq	%rcx, 352(%rsp)
    movl	$5, %ecx
    cmpl	$5120, %r15d
    je	.LBB10_9
    leaq	5120(%rdi), %rcx
    movq	%rcx, 360(%rsp)
    movl	$6, %ecx
    cmpl	$6144, %r15d
    je	.LBB10_9
    leaq	6144(%rdi), %rcx
    movq	%rcx, 368(%rsp)
    movl	$7, %ecx
    cmpl	$7168, %r15d
    je	.LBB10_9
    leaq	7168(%rdi), %rcx
    movq	%rcx, 376(%rsp)
    movl	$8, %ecx
    cmpl	$8192, %r15d
    je	.LBB10_9
    callq	_RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed
.LBB10_20:
    movq	%r15, %r14
.LBB10_15:
    shrq	$5, %r10
    cmpq	%r10, %rbx
    cmovbq	%rbx, %r10
    testq	%r10, %r10
    movq	%r14, %rsi
    je	.LBB10_25
    movq	%r12, %rdi
    movl	36(%rsp), %edx
    movl	%edx, %eax
    orb	$1, %al
    movl	%edx, %ecx
    orb	$2, %cl
    shlq	$3, %r10
    xorl	%ebx, %ebx
    movzbl	%al, %eax
    movl	%eax, 96(%rsp)
    leaq	128(%rsp), %r12
    movzbl	%dl, %r14d
    movzbl	%cl, %eax
    movl	%eax, 108(%rsp)
    movq	%rsi, 64(%rsp)
    movq	%r10, 40(%rsp)
    movq	%r11, 56(%rsp)
    movq	%rdi, 48(%rsp)
    .p2align	4
.LBB10_17:
    movq	(%rdi,%rbx), %r15
    movups	(%rsi), %xmm0
    movups	16(%rsi), %xmm1
    movaps	%xmm1, 144(%rsp)
    movaps	%xmm0, 128(%rsp)
    movq	%r12, %rdi
    movq	%r15, %rsi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	96(%rsp), %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	64(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	128(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	192(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	256(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	320(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	384(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	448(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	512(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	576(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	640(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	704(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	768(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	832(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    leaq	896(%r15), %rsi
    movq	%r12, %rdi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    addq	$960, %r15
    movq	%r12, %rdi
    movq	%r15, %rsi
    movl	$64, %edx
    movq	%r13, %rcx
    movl	108(%rsp), %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    movq	48(%rsp), %rdi
    movq	56(%rsp), %r11
    movq	40(%rsp), %r10
    movq	64(%rsp), %rsi
    movaps	128(%rsp), %xmm0
    movaps	144(%rsp), %xmm1
    movups	%xmm1, 16(%r11,%rbx,4)
    movups	%xmm0, (%r11,%rbx,4)
    incq	%r13
    addq	$8, %rbx
    cmpq	%rbx, %r10
    jne	.LBB10_17
.LBB10_25:
    movq	88(%rsp), %rdx
    testq	%rdx, %rdx
    je	.LBB10_26
    movq	%rsi, %rax
    leaq	448(%rsp), %rbx
    movq	80(%rsp), %rsi
    addq	120(%rsp), %rsi
    movq	72(%rsp), %rcx
    movq	112(%rsp), %r14
    addq	%r14, %rcx
    xorps	%xmm0, %xmm0
    movaps	%xmm0, 432(%rsp)
    movaps	%xmm0, 416(%rsp)
    movaps	%xmm0, 400(%rsp)
    movaps	%xmm0, 384(%rsp)
    movups	(%rax), %xmm0
    movups	16(%rax), %xmm1
    movaps	%xmm0, (%rbx)
    movaps	%xmm1, 16(%rbx)
    movq	%rcx, 480(%rsp)
    movw	$0, 488(%rsp)
    movl	36(%rsp), %eax
    movb	%al, 490(%rsp)
    movl	104(%rsp), %eax
    movb	%al, 491(%rsp)
    leaq	384(%rsp), %rdi
    callq	_RNvMsc_Cs20BMoXMH99Z_6blake3NtB5_10ChunkState6update
    cmpb	$0, 489(%rsp)
    sete	%al
    orb	490(%rsp), %al
    orb	$2, %al
    movzbl	488(%rsp), %edx
    movq	480(%rsp), %rcx
    movzbl	491(%rsp), %esi
    movaps	(%rbx), %xmm0
    movaps	16(%rbx), %xmm1
    movaps	%xmm0, 192(%rsp)
    movaps	%xmm1, 208(%rsp)
    movaps	384(%rsp), %xmm0
    movaps	400(%rsp), %xmm1
    movaps	416(%rsp), %xmm2
    movaps	432(%rsp), %xmm3
    movaps	%xmm0, 128(%rsp)
    movaps	%xmm1, 144(%rsp)
    movaps	%xmm2, 160(%rsp)
    movaps	%xmm3, 176(%rsp)
    movb	%dl, 232(%rsp)
    movq	%rcx, 224(%rsp)
    movb	%al, 233(%rsp)
    movb	%sil, 234(%rsp)
    leal	-2(%rsi), %edi
    movzbl	%dl, %edx
    movzbl	%al, %r8d
    cmpl	$2, %edi
    jae	.LBB10_38
    leaq	128(%rsp), %rsi
    movq	%rbx, %rdi
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    jmp	.LBB10_42
.LBB10_26:
    movq	112(%rsp), %r14
    jmp	.LBB10_54
.LBB10_38:
    cmpl	$1, %esi
    jne	.LBB10_39
    leaq	128(%rsp), %rsi
    movq	%rbx, %rdi
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    jmp	.LBB10_42
.LBB10_39:
    leaq	128(%rsp), %rsi
    movq	%rbx, %rdi
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
.LBB10_42:
    movl	%r14d, %edi
    shll	$5, %edi
    movq	24(%rbp), %rsi
    movq	%rsi, %rdx
    subq	%rdi, %rdx
    jb	.LBB10_58
    cmpq	$31, %rdx
    jbe	.LBB10_59
    movaps	448(%rsp), %xmm0
    movaps	464(%rsp), %xmm1
    movq	16(%rbp), %rax
    movups	%xmm0, (%rax,%rdi)
    movups	%xmm1, 16(%rax,%rdi)
    incq	%r14
.LBB10_54:
    movq	%r14, %rax
    leaq	-40(%rbp), %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    .cfi_def_cfa %rsp, 8
    retq
.LBB10_57:
    .cfi_def_cfa %rbp, 16
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
.LBB10_60:
    movl	$512, %edx
    xorl	%edi, %edi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB10_58:
    movq	%rsi, %rdx
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB10_59:
    movl	$32, %esi
    xorl	%edi, %edi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB10_50:
    movl	$64, %esi
    xorl	%edi, %edi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.Lfunc_end10:
    .size	_RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_, .Lfunc_end10-_RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_
    .cfi_endproc
    .section	.rodata._RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_,"a",@progbits
    .p2align	2, 0x0
.LJTI10_0:
    .long	.LBB10_10-.LJTI10_0
    .long	.LBB10_13-.LJTI10_0
    .long	.LBB10_22-.LJTI10_0
    .long	.LBB10_23-.LJTI10_0

    .section	.text._RNvCs20BMoXMH99Z_6blake325compress_parents_parallel,"ax",@progbits
    .p2align	4
    .type	_RNvCs20BMoXMH99Z_6blake325compress_parents_parallel,@function
_RNvCs20BMoXMH99Z_6blake325compress_parents_parallel:
.Lfunc_begin11:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    subq	$168, %rsp
    .cfi_def_cfa_offset 224
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, 8(%rsp)
    movq	%rdx, %r12
    movl	%esi, %r11d
    andl	$960, %r11d
    je	.LBB11_1
    movq	%rdi, 104(%rsp)
    cmpl	$64, %r11d
    jne	.LBB11_21
    movl	$1, %edx
    jmp	.LBB11_4
.LBB11_1:
    xorl	%eax, %eax
    xorl	%edx, %edx
    jmp	.LBB11_5
.LBB11_21:
    leaq	64(%rdi), %rax
    movq	%rax, 112(%rsp)
    cmpl	$128, %r11d
    jne	.LBB11_23
    movl	$2, %edx
    jmp	.LBB11_4
.LBB11_23:
    leaq	128(%rdi), %rax
    movq	%rax, 120(%rsp)
    cmpl	$192, %r11d
    jne	.LBB11_25
    movl	$3, %edx
.LBB11_4:
    xorl	%eax, %eax
.LBB11_5:
    movq	224(%rsp), %r9
    andl	$63, %esi
    leaq	104(%rsp), %rbp
    movl	%edx, 96(%rsp)
    movl	%edx, %r15d
    orb	$4, %cl
    movzbl	%r8b, %edx
    leaq	.LJTI11_0(%rip), %r8
    movslq	(%r8,%rdx,4), %rdx
    addq	%r8, %rdx
    movq	%rdi, 80(%rsp)
    movq	%rsi, 88(%rsp)
    movq	%r11, 72(%rsp)
    movq	%r15, 24(%rsp)
    jmpq	*%rdx
.LBB11_6:
    movq	%r9, %rbx
    shrq	$5, %rbx
    cmpq	%rbx, %r15
    cmovbq	%r15, %rbx
    testq	%rbx, %rbx
    je	.LBB11_19
    shlq	$3, %rbx
    xorl	%r15d, %r15d
    movzbl	%cl, %ebp
    leaq	32(%rsp), %r14
    .p2align	4
.LBB11_8:
    movq	104(%rsp,%r15), %rsi
    movups	(%r12), %xmm0
    movups	16(%r12), %xmm1
    movaps	%xmm1, 48(%rsp)
    movaps	%xmm0, 32(%rsp)
    movq	%r14, %rdi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    movaps	32(%rsp), %xmm0
    movq	8(%rsp), %rax
    movups	%xmm0, (%rax,%r15,4)
    movaps	48(%rsp), %xmm0
    movups	%xmm0, 16(%rax,%r15,4)
    addq	$8, %r15
    cmpq	%r15, %rbx
    jne	.LBB11_8
    jmp	.LBB11_19
.LBB11_17:
    movzbl	%cl, %ecx
    movq	%rbp, %rdi
    movq	%r15, %rsi
    movq	%r12, %rdx
    movq	8(%rsp), %r8
    callq	_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj40_EB4_
    jmp	.LBB11_19
.LBB11_18:
    movzbl	%cl, %ecx
    movq	%rbp, %rdi
    movq	%r15, %rsi
    movq	%r12, %rdx
    movq	8(%rsp), %r8
    callq	_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj40_EB4_
    jmp	.LBB11_19
.LBB11_9:
    cmpq	$127, %r9
    seta	%dl
    andb	%dl, %al
    cmpb	$1, %al
    movl	%ecx, 20(%rsp)
    jne	.LBB11_10
    movzbl	%cl, %r14d
    movq	8(%rsp), %rbx
    movq	%r9, %r13
    .p2align	4
.LBB11_15:
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movl	$1, %esi
    movq	%rbp, %rdi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    movl	$1, %r8d
    movl	%r14d, %r9d
    pushq	%rbx
    .cfi_adjust_cfa_offset 8
    pushq	$0
    .cfi_adjust_cfa_offset 8
    pushq	$0
    .cfi_adjust_cfa_offset 8
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse25hash4
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    addq	$-4, %r15
    addq	$32, %rbp
    addq	$-128, %r13
    subq	$-128, %rbx
    cmpq	$4, %r15
    jb	.LBB11_11
    cmpq	$127, %r13
    ja	.LBB11_15
    jmp	.LBB11_11
.LBB11_10:
    movq	%r9, %r13
    movq	8(%rsp), %rbx
.LBB11_11:
    shrq	$5, %r13
    cmpq	%r13, %r15
    cmovbq	%r15, %r13
    testq	%r13, %r13
    movl	20(%rsp), %eax
    je	.LBB11_19
    shlq	$3, %r13
    xorl	%r15d, %r15d
    movzbl	%al, %r14d
    .p2align	4
.LBB11_13:
    movq	(%rbp,%r15), %rsi
    movups	(%r12), %xmm0
    movups	16(%r12), %xmm1
    movaps	%xmm1, 48(%rsp)
    movaps	%xmm0, 32(%rsp)
    leaq	32(%rsp), %rdi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	%r14d, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
    movaps	32(%rsp), %xmm0
    movaps	48(%rsp), %xmm1
    movups	%xmm1, 16(%rbx,%r15,4)
    movups	%xmm0, (%rbx,%r15,4)
    addq	$8, %r15
    cmpq	%r15, %r13
    jne	.LBB11_13
.LBB11_19:
    movq	88(%rsp), %rcx
    testq	%rcx, %rcx
    je	.LBB11_20
    movq	24(%rsp), %rax
    movl	%eax, %edi
    shll	$5, %edi
    movq	224(%rsp), %rsi
    movq	%rsi, %rdx
    subq	%rdi, %rdx
    jb	.LBB11_36
    cmpq	$31, %rdx
    jbe	.LBB11_37
    cmpl	$32, %ecx
    jne	.LBB11_38
    movq	80(%rsp), %rcx
    addq	72(%rsp), %rcx
    movups	(%rcx), %xmm0
    movups	16(%rcx), %xmm1
    movq	8(%rsp), %rcx
    movups	%xmm1, 16(%rcx,%rdi)
    movups	%xmm0, (%rcx,%rdi)
    incq	%rax
    jmp	.LBB11_35
.LBB11_20:
    movq	24(%rsp), %rax
.LBB11_35:
    addq	$168, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.LBB11_25:
    .cfi_def_cfa_offset 224
    leaq	192(%rdi), %rax
    movq	%rax, 128(%rsp)
    movl	$4, %edx
    movb	$1, %al
    cmpl	$256, %r11d
    je	.LBB11_5
    leaq	256(%rdi), %rdx
    movq	%rdx, 136(%rsp)
    movl	$5, %edx
    cmpl	$320, %r11d
    je	.LBB11_5
    leaq	320(%rdi), %rdx
    movq	%rdx, 144(%rsp)
    movl	$6, %edx
    cmpl	$384, %r11d
    je	.LBB11_5
    leaq	384(%rdi), %rdx
    movq	%rdx, 152(%rsp)
    movl	$7, %edx
    cmpl	$448, %r11d
    je	.LBB11_5
    leaq	448(%rdi), %rdx
    movq	%rdx, 160(%rsp)
    movl	$8, %edx
    cmpl	$512, %r11d
    je	.LBB11_5
    callq	_RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed
.LBB11_36:
    movq	%rsi, %rdx
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB11_37:
    movl	$32, %esi
    xorl	%edi, %edi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB11_38:
    movq	%rcx, %rdi
    callq	_RNvNvNtCs8uuN1nrGffB_4core5slice20copy_from_slice_impl17len_mismatch_fail
.Lfunc_end11:
    .size	_RNvCs20BMoXMH99Z_6blake325compress_parents_parallel, .Lfunc_end11-_RNvCs20BMoXMH99Z_6blake325compress_parents_parallel
    .cfi_endproc
    .section	.rodata._RNvCs20BMoXMH99Z_6blake325compress_parents_parallel,"a",@progbits
    .p2align	2, 0x0
.LJTI11_0:
    .long	.LBB11_6-.LJTI11_0
    .long	.LBB11_9-.LJTI11_0
    .long	.LBB11_17-.LJTI11_0
    .long	.LBB11_18-.LJTI11_0

    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0
.LCPI12_0:
    .long	1779033703
    .long	1779033703
    .long	1779033703
    .long	1779033703
.LCPI12_1:
    .long	3144134277
    .long	3144134277
    .long	3144134277
    .long	3144134277
.LCPI12_2:
    .long	4194304
    .long	4194304
    .long	4194304
    .long	4194304
.LCPI12_3:
    .long	1013904242
    .long	1013904242
    .long	1013904242
    .long	1013904242
.LCPI12_4:
    .long	2773480762
    .long	2773480762
    .long	2773480762
    .long	2773480762
    .section	.text._RNvNtCs20BMoXMH99Z_6blake34sse25hash4,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs20BMoXMH99Z_6blake34sse25hash4,@function
_RNvNtCs20BMoXMH99Z_6blake34sse25hash4:
.Lfunc_begin12:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    subq	$240, %rsp
    .cfi_def_cfa_offset 272
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %rbp, -16
    movq	288(%rsp), %rax
    xorb	$1, %r8b
    movzbl	%r8b, %r8d
    leaq	(%rcx,%r8), %r10
    movq	%r10, %xmm0
    movq	%rcx, %xmm2
    punpcklqdq	%xmm0, %xmm2
    leaq	(%rcx,%r8,2), %r10
    leaq	(%r8,%r8,2), %r8
    addq	%rcx, %r8
    movd	%r10d, %xmm0
    movd	%r8d, %xmm1
    punpcklqdq	%xmm0, %xmm1
    movdqa	%xmm2, %xmm0
    shufps	$40, %xmm1, %xmm0
    movaps	%xmm0, 208(%rsp)
    shrq	$32, %r10
    shrq	$32, %r8
    movd	%r10d, %xmm0
    movd	%r8d, %xmm1
    punpcklqdq	%xmm0, %xmm1
    shufps	$45, %xmm1, %xmm2
    movaps	%xmm2, 224(%rsp)
    movdqu	16(%rdx), %xmm0
    pshufd	$255, %xmm0, %xmm3
    pshufd	$170, %xmm0, %xmm1
    pshufd	$85, %xmm0, %xmm4
    pshufd	$0, %xmm0, %xmm0
    movd	12(%rdx), %xmm2
    pshufd	$0, %xmm2, %xmm13
    movd	8(%rdx), %xmm2
    pshufd	$0, %xmm2, %xmm12
    movd	4(%rdx), %xmm2
    pshufd	$0, %xmm2, %xmm14
    movd	(%rdx), %xmm2
    pshufd	$0, %xmm2, %xmm11
    movzbl	272(%rsp), %ebp
    orb	%r9b, %bpl
    movq	(%rdi), %rcx
    movq	8(%rdi), %rdx
    movq	16(%rdi), %r8
    movq	24(%rdi), %rdi
    shlq	$6, %rsi
    leaq	-64(%rsi), %r10
    xorl	%r11d, %r11d
    movzbl	280(%rsp), %ebx
    .p2align	4
.LBB12_1:
    movups	(%rcx,%r11), %xmm15
    movups	16(%rcx,%r11), %xmm2
    movaps	%xmm2, -112(%rsp)
    movups	32(%rcx,%r11), %xmm2
    movaps	%xmm2, -96(%rsp)
    movups	(%rdx,%r11), %xmm2
    movups	16(%rdx,%r11), %xmm5
    movups	32(%rdx,%r11), %xmm8
    movups	(%r8,%r11), %xmm6
    movaps	%xmm6, 176(%rsp)
    movups	16(%r8,%r11), %xmm7
    movups	32(%r8,%r11), %xmm6
    movaps	%xmm6, -128(%rsp)
    movups	(%rdi,%r11), %xmm9
    movups	16(%rdi,%r11), %xmm10
    movaps	%xmm15, %xmm6
    unpckhps	%xmm2, %xmm15
    movaps	%xmm15, -32(%rsp)
    unpcklps	%xmm2, %xmm6
    movaps	%xmm6, -48(%rsp)
    movaps	176(%rsp), %xmm2
    movaps	%xmm2, %xmm6
    unpcklps	%xmm9, %xmm6
    movaps	%xmm6, 192(%rsp)
    unpckhps	%xmm9, %xmm2
    movaps	%xmm2, 176(%rsp)
    movaps	-112(%rsp), %xmm2
    movaps	%xmm2, %xmm6
    unpcklps	%xmm5, %xmm6
    movaps	%xmm6, -16(%rsp)
    unpckhps	%xmm5, %xmm2
    movaps	%xmm2, -112(%rsp)
    movaps	%xmm7, %xmm2
    unpcklps	%xmm10, %xmm2
    movaps	%xmm2, -80(%rsp)
    unpckhps	%xmm10, %xmm7
    movaps	-96(%rsp), %xmm2
    movaps	%xmm2, %xmm6
    unpckhps	%xmm8, %xmm2
    movaps	%xmm2, -96(%rsp)
    unpcklps	%xmm8, %xmm6
    movups	32(%rdi,%r11), %xmm8
    movaps	-128(%rsp), %xmm2
    movaps	%xmm2, %xmm9
    unpckhps	%xmm8, %xmm2
    movaps	%xmm2, -128(%rsp)
    unpcklps	%xmm8, %xmm9
    movups	48(%rcx,%r11), %xmm5
    movups	48(%rdx,%r11), %xmm8
    movaps	%xmm5, %xmm2
    unpcklps	%xmm8, %xmm2
    movaps	%xmm2, -64(%rsp)
    unpckhps	%xmm8, %xmm5
    movups	48(%r8,%r11), %xmm10
    movups	48(%rdi,%r11), %xmm15
    movaps	%xmm10, %xmm8
    unpcklps	%xmm15, %xmm8
    unpckhps	%xmm15, %xmm10
    movaps	-112(%rsp), %xmm2
    movaps	%xmm2, %xmm15
    movlhps	%xmm7, %xmm15
    movaps	%xmm15, 64(%rsp)
    unpckhpd	%xmm7, %xmm2
    movaps	%xmm2, -112(%rsp)
    movaps	%xmm6, %xmm2
    unpckhpd	%xmm9, %xmm2
    movaps	%xmm2, 16(%rsp)
    movlhps	%xmm9, %xmm6
    movaps	%xmm6, 96(%rsp)
    movaps	-96(%rsp), %xmm2
    movaps	%xmm2, %xmm6
    movaps	-128(%rsp), %xmm7
    movlhps	%xmm7, %xmm6
    movaps	%xmm6, 48(%rsp)
    unpckhpd	%xmm7, %xmm2
    movaps	%xmm2, -96(%rsp)
    movaps	%xmm5, %xmm2
    movlhps	%xmm10, %xmm5
    movaps	%xmm5, 32(%rsp)
    unpckhpd	%xmm10, %xmm2
    movaps	%xmm2, 112(%rsp)
    movdqa	-16(%rsp), %xmm2
    movdqa	%xmm2, %xmm5
    movdqa	-80(%rsp), %xmm6
    punpckhqdq	%xmm6, %xmm5
    movdqa	%xmm5, 80(%rsp)
    punpcklqdq	%xmm6, %xmm2
    movdqa	%xmm2, %xmm6
    movdqa	%xmm2, -16(%rsp)
    movaps	-64(%rsp), %xmm2
    movaps	%xmm2, %xmm5
    unpckhpd	%xmm8, %xmm2
    movaps	%xmm2, -64(%rsp)
    movlhps	%xmm8, %xmm5
    movaps	%xmm5, -80(%rsp)
    movdqa	-32(%rsp), %xmm2
    punpcklqdq	176(%rsp), %xmm2
    movdqa	%xmm2, 128(%rsp)
    paddd	%xmm4, %xmm14
    paddd	%xmm2, %xmm14
    movdqa	%xmm14, %xmm8
    pxor	224(%rsp), %xmm8
    movdqa	%xmm8, %xmm5
    psrld	$16, %xmm5
    pslld	$16, %xmm8
    por	%xmm5, %xmm8
    movdqa	-48(%rsp), %xmm2
    punpcklqdq	192(%rsp), %xmm2
    movdqa	%xmm2, 144(%rsp)
    paddd	%xmm0, %xmm11
    paddd	%xmm2, %xmm11
    movdqa	%xmm11, %xmm7
    pxor	208(%rsp), %xmm7
    movdqa	%xmm7, %xmm5
    psrld	$16, %xmm5
    pslld	$16, %xmm7
    por	%xmm5, %xmm7
    paddd	%xmm1, %xmm12
    paddd	%xmm6, %xmm12
    movdqa	%xmm12, %xmm5
    psrld	$16, %xmm5
    movdqa	%xmm12, %xmm15
    pslld	$16, %xmm15
    por	%xmm5, %xmm15
    cmpq	%r11, %r10
    movl	$0, %r14d
    cmovel	%ebx, %r14d
    orb	%bpl, %r14b
    movzbl	%r14b, %ebp
    paddd	%xmm3, %xmm13
    movd	%ebp, %xmm5
    pshufd	$0, %xmm5, %xmm9
    paddd	64(%rsp), %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm13, %xmm5
    psrld	$16, %xmm5
    pslld	$16, %xmm9
    por	%xmm5, %xmm9
    pxor	.LCPI12_2(%rip), %xmm15
    movdqa	%xmm15, %xmm2
    paddd	.LCPI12_3(%rip), %xmm2
    movdqa	%xmm2, 160(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm1
    por	%xmm5, %xmm1
    movdqa	%xmm9, %xmm2
    paddd	.LCPI12_4(%rip), %xmm2
    movdqa	%xmm2, (%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm5
    pslld	$20, %xmm3
    psrld	$12, %xmm5
    por	%xmm5, %xmm3
    movdqa	%xmm8, %xmm10
    paddd	.LCPI12_1(%rip), %xmm10
    pxor	%xmm10, %xmm4
    movdqa	%xmm4, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm4
    por	%xmm5, %xmm4
    movdqa	-48(%rsp), %xmm5
    punpckhqdq	192(%rsp), %xmm5
    movdqa	%xmm5, -48(%rsp)
    movdqa	%xmm7, %xmm2
    paddd	.LCPI12_0(%rip), %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    movdqa	-32(%rsp), %xmm6
    punpckhqdq	176(%rsp), %xmm6
    movdqa	%xmm6, -32(%rsp)
    paddd	%xmm5, %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	%xmm6, %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm8
    movdqa	%xmm8, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm8
    por	%xmm2, %xmm8
    movdqa	%xmm8, %xmm6
    paddd	80(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm15
    por	%xmm2, %xmm15
    paddd	-112(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$24, %xmm9
    psrld	$8, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    movdqa	%xmm10, %xmm5
    paddd	%xmm8, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    movdqa	160(%rsp), %xmm8
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    movdqa	(%rsp), %xmm10
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	96(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm9
    por	%xmm2, %xmm9
    paddd	48(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	-80(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	32(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$16, %xmm15
    psrld	$16, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	16(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm9
    por	%xmm2, %xmm9
    paddd	-96(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	-64(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	112(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$24, %xmm15
    psrld	$8, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	128(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	-32(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	-112(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm15
    por	%xmm2, %xmm15
    paddd	-16(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$16, %xmm9
    psrld	$16, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	64(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	48(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	144(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm15
    por	%xmm2, %xmm15
    paddd	-64(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$24, %xmm9
    psrld	$8, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	-48(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm9
    por	%xmm2, %xmm9
    paddd	-80(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	16(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	112(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$16, %xmm15
    psrld	$16, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	-96(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm9
    por	%xmm2, %xmm9
    paddd	80(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	32(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	96(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$24, %xmm15
    psrld	$8, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	-32(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	48(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	-64(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm15
    por	%xmm2, %xmm15
    paddd	-112(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$16, %xmm9
    psrld	$16, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	-16(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	-80(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	128(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm15
    por	%xmm2, %xmm15
    paddd	32(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$24, %xmm9
    psrld	$8, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	64(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm9
    por	%xmm2, %xmm9
    paddd	16(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	-96(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	96(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$16, %xmm15
    psrld	$16, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	80(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm9
    por	%xmm2, %xmm9
    paddd	144(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	112(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	-48(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$24, %xmm15
    psrld	$8, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	48(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	-80(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	32(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm15
    por	%xmm2, %xmm15
    paddd	-64(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$16, %xmm9
    psrld	$16, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	-112(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	16(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	-32(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm15
    por	%xmm2, %xmm15
    paddd	112(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$24, %xmm9
    psrld	$8, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	-16(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm9
    por	%xmm2, %xmm9
    paddd	-96(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	80(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	-48(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$16, %xmm15
    psrld	$16, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	144(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm9
    por	%xmm2, %xmm9
    paddd	128(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	96(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	64(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$24, %xmm15
    psrld	$8, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	-80(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	16(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	112(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm15
    por	%xmm2, %xmm15
    paddd	32(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$16, %xmm9
    psrld	$16, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	-64(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	-96(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	48(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm15
    por	%xmm2, %xmm15
    paddd	96(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$24, %xmm9
    psrld	$8, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	-112(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm9
    por	%xmm2, %xmm9
    paddd	80(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	144(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	64(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$16, %xmm15
    psrld	$16, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	128(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm9
    por	%xmm2, %xmm9
    paddd	-32(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	-48(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	-16(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$24, %xmm15
    psrld	$8, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	16(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	-96(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	96(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm15
    por	%xmm2, %xmm15
    paddd	112(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$16, %xmm9
    psrld	$16, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	32(%rsp), %xmm11
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	80(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	-80(%rsp), %xmm12
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm15
    por	%xmm2, %xmm15
    paddd	-48(%rsp), %xmm13
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$24, %xmm9
    psrld	$8, %xmm2
    por	%xmm2, %xmm9
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	-64(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm9
    por	%xmm2, %xmm9
    paddd	144(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	128(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	-16(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$16, %xmm15
    psrld	$16, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	-32(%rsp), %xmm11
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm9
    por	%xmm2, %xmm9
    paddd	48(%rsp), %xmm14
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	64(%rsp), %xmm12
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm6
    por	%xmm2, %xmm6
    paddd	-112(%rsp), %xmm13
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$24, %xmm15
    psrld	$8, %xmm2
    por	%xmm2, %xmm15
    paddd	%xmm7, %xmm10
    pxor	%xmm10, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm6, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	-96(%rsp), %xmm11
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	80(%rsp), %xmm14
    paddd	-48(%rsp), %xmm12
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	96(%rsp), %xmm13
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm7
    por	%xmm2, %xmm7
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    pslld	$16, %xmm6
    psrld	$16, %xmm2
    por	%xmm2, %xmm6
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm15
    por	%xmm2, %xmm15
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$16, %xmm9
    psrld	$16, %xmm2
    por	%xmm2, %xmm9
    paddd	%xmm15, %xmm8
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm9, %xmm10
    movdqa	%xmm10, (%rsp)
    pxor	%xmm10, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	112(%rsp), %xmm11
    paddd	%xmm6, %xmm5
    pxor	%xmm5, %xmm4
    movdqa	%xmm5, %xmm10
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	144(%rsp), %xmm14
    paddd	16(%rsp), %xmm12
    movdqa	-128(%rsp), %xmm5
    paddd	%xmm7, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	64(%rsp), %xmm13
    paddd	%xmm0, %xmm11
    pxor	%xmm11, %xmm7
    movdqa	%xmm7, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm7
    por	%xmm2, %xmm7
    paddd	%xmm4, %xmm14
    pxor	%xmm14, %xmm6
    movdqa	%xmm6, %xmm2
    pslld	$24, %xmm6
    psrld	$8, %xmm2
    por	%xmm2, %xmm6
    paddd	%xmm1, %xmm12
    pxor	%xmm12, %xmm15
    movdqa	%xmm15, %xmm2
    psrld	$8, %xmm2
    pslld	$24, %xmm15
    por	%xmm2, %xmm15
    paddd	%xmm3, %xmm13
    pxor	%xmm13, %xmm9
    movdqa	%xmm9, %xmm2
    pslld	$24, %xmm9
    psrld	$8, %xmm2
    por	%xmm2, %xmm9
    paddd	%xmm15, %xmm8
    movdqa	%xmm8, 160(%rsp)
    pxor	%xmm8, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    movdqa	(%rsp), %xmm8
    paddd	%xmm9, %xmm8
    pxor	%xmm8, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	32(%rsp), %xmm11
    paddd	%xmm6, %xmm10
    pxor	%xmm10, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	128(%rsp), %xmm14
    paddd	-32(%rsp), %xmm12
    paddd	%xmm7, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	-112(%rsp), %xmm13
    paddd	%xmm4, %xmm11
    pxor	%xmm11, %xmm9
    movdqa	%xmm9, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm9
    por	%xmm2, %xmm9
    paddd	%xmm1, %xmm14
    pxor	%xmm14, %xmm7
    movdqa	%xmm7, %xmm2
    pslld	$16, %xmm7
    psrld	$16, %xmm2
    por	%xmm2, %xmm7
    paddd	%xmm3, %xmm12
    pxor	%xmm12, %xmm6
    movdqa	%xmm6, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm6
    por	%xmm2, %xmm6
    paddd	%xmm0, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm2
    pslld	$16, %xmm15
    psrld	$16, %xmm2
    por	%xmm2, %xmm15
    movdqa	%xmm8, %xmm2
    paddd	%xmm7, %xmm2
    movdqa	%xmm2, (%rsp)
    paddd	%xmm6, %xmm5
    movdqa	%xmm5, -128(%rsp)
    movdqa	160(%rsp), %xmm8
    paddd	%xmm9, %xmm8
    movdqa	%xmm8, 160(%rsp)
    pxor	%xmm2, %xmm1
    pxor	%xmm5, %xmm3
    paddd	48(%rsp), %xmm11
    pxor	%xmm8, %xmm4
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	-80(%rsp), %xmm14
    paddd	-16(%rsp), %xmm12
    movdqa	%xmm10, %xmm2
    paddd	%xmm15, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm0
    paddd	-64(%rsp), %xmm13
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    movdqa	%xmm14, %xmm10
    paddd	%xmm1, %xmm10
    por	%xmm2, %xmm0
    movdqa	%xmm12, %xmm8
    paddd	%xmm3, %xmm8
    movdqa	%xmm13, %xmm5
    paddd	%xmm4, %xmm11
    movdqa	%xmm11, -96(%rsp)
    paddd	%xmm0, %xmm5
    pxor	%xmm10, %xmm7
    pxor	%xmm8, %xmm6
    pxor	%xmm11, %xmm9
    movdqa	%xmm7, %xmm11
    psrld	$8, %xmm11
    pslld	$24, %xmm7
    por	%xmm11, %xmm7
    movdqa	%xmm9, %xmm11
    psrld	$8, %xmm11
    pslld	$24, %xmm9
    por	%xmm11, %xmm9
    movdqa	%xmm6, %xmm11
    psrld	$8, %xmm11
    pslld	$24, %xmm6
    pxor	%xmm5, %xmm15
    por	%xmm11, %xmm6
    movdqa	%xmm15, %xmm11
    pslld	$24, %xmm15
    psrld	$8, %xmm11
    por	%xmm11, %xmm15
    movdqa	(%rsp), %xmm11
    paddd	%xmm7, %xmm11
    movdqa	%xmm11, (%rsp)
    movdqa	-128(%rsp), %xmm13
    paddd	%xmm6, %xmm13
    movdqa	160(%rsp), %xmm12
    paddd	%xmm9, %xmm12
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm15, %xmm2
    pxor	%xmm11, %xmm1
    pxor	%xmm13, %xmm3
    pxor	%xmm12, %xmm4
    movdqa	%xmm1, %xmm11
    psrld	$7, %xmm11
    pslld	$25, %xmm1
    por	%xmm11, %xmm1
    movdqa	%xmm4, %xmm11
    psrld	$7, %xmm11
    pslld	$25, %xmm4
    por	%xmm11, %xmm4
    movdqa	%xmm3, %xmm11
    psrld	$7, %xmm11
    pslld	$25, %xmm3
    pxor	%xmm2, %xmm0
    por	%xmm11, %xmm3
    movdqa	%xmm0, %xmm11
    pslld	$25, %xmm0
    psrld	$7, %xmm11
    por	%xmm11, %xmm0
    movdqa	%xmm13, %xmm11
    pxor	-96(%rsp), %xmm11
    movdqa	%xmm2, %xmm14
    pxor	%xmm10, %xmm14
    pxor	%xmm8, %xmm12
    movdqa	(%rsp), %xmm13
    pxor	%xmm5, %xmm13
    pxor	%xmm6, %xmm4
    pxor	%xmm15, %xmm1
    pxor	%xmm7, %xmm0
    pxor	%xmm9, %xmm3
    prefetcht0	256(%rcx,%r11)
    prefetcht0	256(%rdx,%r11)
    prefetcht0	256(%r8,%r11)
    prefetcht0	256(%rdi,%r11)
    addq	$64, %r11
    movl	%r9d, %ebp
    cmpq	%r11, %rsi
    jne	.LBB12_1
    movdqa	%xmm11, %xmm2
    punpckldq	%xmm14, %xmm2
    punpckhdq	%xmm14, %xmm11
    movdqa	%xmm12, %xmm5
    punpckldq	%xmm13, %xmm5
    punpckhdq	%xmm13, %xmm12
    movdqa	%xmm2, %xmm6
    punpcklqdq	%xmm5, %xmm6
    punpckhqdq	%xmm5, %xmm2
    movdqa	%xmm11, %xmm5
    punpcklqdq	%xmm12, %xmm5
    punpckhqdq	%xmm12, %xmm11
    movdqa	%xmm0, %xmm7
    punpckldq	%xmm4, %xmm7
    punpckhdq	%xmm4, %xmm0
    movdqa	%xmm1, %xmm4
    punpckldq	%xmm3, %xmm4
    punpckhdq	%xmm3, %xmm1
    movdqa	%xmm7, %xmm3
    punpcklqdq	%xmm4, %xmm3
    punpckhqdq	%xmm4, %xmm7
    movdqa	%xmm0, %xmm4
    punpcklqdq	%xmm1, %xmm4
    punpckhqdq	%xmm1, %xmm0
    movdqu	%xmm6, (%rax)
    movdqu	%xmm3, 16(%rax)
    movdqu	%xmm2, 32(%rax)
    movdqu	%xmm7, 48(%rax)
    movdqu	%xmm5, 64(%rax)
    movdqu	%xmm4, 80(%rax)
    movdqu	%xmm11, 96(%rax)
    movdqu	%xmm0, 112(%rax)
    addq	$240, %rsp
    .cfi_def_cfa_offset 32
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end12:
    .size	_RNvNtCs20BMoXMH99Z_6blake34sse25hash4, .Lfunc_end12-_RNvNtCs20BMoXMH99Z_6blake34sse25hash4
    .cfi_endproc

    .section	.text._RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj40_EB4_,"ax",@progbits
    .p2align	4
    .type	_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj40_EB4_,@function
_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj40_EB4_:
.Lfunc_begin13:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rdx, %r15
    movq	%rsi, %r13
    movq	%rdi, %r12
    cmpq	$4, %rsi
    setae	%al
    cmpq	$127, %r9
    seta	%dl
    andb	%al, %dl
    cmpb	$1, %dl
    movl	%ecx, 12(%rsp)
    jne	.LBB13_3
    movzbl	%cl, %ebp
    .p2align	4
.LBB13_2:
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movl	$1, %esi
    movq	%r12, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    movl	$1, %r8d
    movl	%ebp, %r9d
    pushq	%r14
    .cfi_adjust_cfa_offset 8
    pushq	$0
    .cfi_adjust_cfa_offset 8
    pushq	$0
    .cfi_adjust_cfa_offset 8
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse415hash4
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    addq	$-4, %r13
    addq	$32, %r12
    addq	$-128, %rbx
    subq	$-128, %r14
    cmpq	$4, %r13
    jb	.LBB13_3
    cmpq	$127, %rbx
    ja	.LBB13_2
.LBB13_3:
    shrq	$5, %rbx
    cmpq	%rbx, %r13
    cmovbq	%r13, %rbx
    testq	%rbx, %rbx
    je	.LBB13_6
    shlq	$3, %rbx
    xorl	%r13d, %r13d
    movzbl	12(%rsp), %ebp
    .p2align	4
.LBB13_5:
    movq	(%r12,%r13), %rsi
    movups	(%r15), %xmm0
    movups	16(%r15), %xmm1
    movaps	%xmm1, 32(%rsp)
    movaps	%xmm0, 16(%rsp)
    leaq	16(%rsp), %rdi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    movaps	16(%rsp), %xmm0
    movaps	32(%rsp), %xmm1
    movups	%xmm1, 16(%r14,%r13,4)
    movups	%xmm0, (%r14,%r13,4)
    addq	$8, %r13
    cmpq	%r13, %rbx
    jne	.LBB13_5
.LBB13_6:
    addq	$56, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end13:
    .size	_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj40_EB4_, .Lfunc_end13-_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj40_EB4_
    .cfi_endproc

    .section	.text._RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj40_EB4_,"ax",@progbits
    .p2align	4
    .type	_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj40_EB4_,@function
_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj40_EB4_:
.Lfunc_begin14:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rdx, %r15
    movq	%rdi, %r12
    cmpq	$8, %rsi
    setae	%al
    cmpq	$256, %r9
    setae	%dl
    testb	%dl, %al
    movl	%ecx, 12(%rsp)
    je	.LBB14_1
    vmovups	(%r15), %ymm0
    movzbl	%cl, %r8d
    xorl	%r13d, %r13d
    movl	$1, %esi
    movq	%r12, %rdi
    xorl	%edx, %edx
    movl	$1, %ecx
    xorl	%r9d, %r9d
    pushq	%r14
    .cfi_adjust_cfa_offset 8
    pushq	$0
    .cfi_adjust_cfa_offset 8
    callq	_RNvNtCs20BMoXMH99Z_6blake34avx25hash8
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    addq	$64, %r12
    addq	$-256, %rbx
    addq	$256, %r14
    jmp	.LBB14_4
.LBB14_1:
    movq	%rsi, %r13
    cmpq	$4, %rsi
    setae	%al
    cmpq	$127, %rbx
    seta	%dl
    andb	%al, %dl
    cmpb	$1, %dl
    jne	.LBB14_4
    movzbl	%cl, %ebp
    .p2align	4
.LBB14_3:
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movl	$1, %esi
    movq	%r12, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    movl	$1, %r8d
    movl	%ebp, %r9d
    pushq	%r14
    .cfi_adjust_cfa_offset 8
    pushq	$0
    .cfi_adjust_cfa_offset 8
    pushq	$0
    .cfi_adjust_cfa_offset 8
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse415hash4
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    addq	$-4, %r13
    addq	$32, %r12
    addq	$-128, %rbx
    subq	$-128, %r14
    cmpq	$4, %r13
    jb	.LBB14_4
    cmpq	$127, %rbx
    ja	.LBB14_3
.LBB14_4:
    shrq	$5, %rbx
    cmpq	%rbx, %r13
    cmovbq	%r13, %rbx
    testq	%rbx, %rbx
    je	.LBB14_7
    movq	%r15, %r13
    shlq	$3, %rbx
    xorl	%r15d, %r15d
    movzbl	12(%rsp), %ebp
    .p2align	4
.LBB14_6:
    movq	(%r12,%r15), %rsi
    vmovups	(%r13), %ymm0
    vmovups	%ymm0, 16(%rsp)
    leaq	16(%rsp), %rdi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	%ebp, %r8d
    vzeroupper
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    vmovups	16(%rsp), %ymm0
    vmovups	%ymm0, (%r14,%r15,4)
    addq	$8, %r15
    cmpq	%r15, %rbx
    jne	.LBB14_6
.LBB14_7:
    addq	$56, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    vzeroupper
    retq
.Lfunc_end14:
    .size	_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj40_EB4_, .Lfunc_end14-_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj40_EB4_
    .cfi_endproc

    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0
.LCPI15_0:
    .byte	2
    .byte	3
    .byte	0
    .byte	1
    .byte	6
    .byte	7
    .byte	4
    .byte	5
    .byte	10
    .byte	11
    .byte	8
    .byte	9
    .byte	14
    .byte	15
    .byte	12
    .byte	13
.LCPI15_1:
    .long	1779033703
    .long	1779033703
    .long	1779033703
    .long	1779033703
.LCPI15_2:
    .long	3144134277
    .long	3144134277
    .long	3144134277
    .long	3144134277
.LCPI15_3:
    .long	4194304
    .long	4194304
    .long	4194304
    .long	4194304
.LCPI15_4:
    .long	1013904242
    .long	1013904242
    .long	1013904242
    .long	1013904242
.LCPI15_5:
    .long	2773480762
    .long	2773480762
    .long	2773480762
    .long	2773480762
.LCPI15_6:
    .byte	1
    .byte	2
    .byte	3
    .byte	0
    .byte	5
    .byte	6
    .byte	7
    .byte	4
    .byte	9
    .byte	10
    .byte	11
    .byte	8
    .byte	13
    .byte	14
    .byte	15
    .byte	12
    .section	.text._RNvNtCs20BMoXMH99Z_6blake35sse415hash4,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs20BMoXMH99Z_6blake35sse415hash4,@function
_RNvNtCs20BMoXMH99Z_6blake35sse415hash4:
.Lfunc_begin15:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    subq	$256, %rsp
    .cfi_def_cfa_offset 288
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %rbp, -16
    movq	304(%rsp), %rax
    xorb	$1, %r8b
    movzbl	%r8b, %r8d
    leaq	(%rcx,%r8), %r10
    leaq	(%rcx,%r8,2), %r11
    leaq	(%r8,%r8,2), %r8
    movd	%ecx, %xmm0
    pinsrd	$1, %r10d, %xmm0
    pinsrd	$2, %r11d, %xmm0
    addq	%rcx, %r8
    pinsrd	$3, %r8d, %xmm0
    movdqa	%xmm0, 224(%rsp)
    shrq	$32, %rcx
    shrq	$32, %r10
    shrq	$32, %r11
    shrq	$32, %r8
    movd	%ecx, %xmm0
    pinsrd	$1, %r10d, %xmm0
    pinsrd	$2, %r11d, %xmm0
    pinsrd	$3, %r8d, %xmm0
    movdqa	%xmm0, 208(%rsp)
    movdqu	16(%rdx), %xmm0
    pshufd	$255, %xmm0, %xmm3
    pshufd	$170, %xmm0, %xmm1
    pshufd	$85, %xmm0, %xmm4
    pshufd	$0, %xmm0, %xmm0
    movd	12(%rdx), %xmm2
    pshufd	$0, %xmm2, %xmm8
    movd	8(%rdx), %xmm2
    pshufd	$0, %xmm2, %xmm15
    movd	4(%rdx), %xmm2
    pshufd	$0, %xmm2, %xmm6
    movd	(%rdx), %xmm2
    pshufd	$0, %xmm2, %xmm14
    movzbl	288(%rsp), %ebp
    orb	%r9b, %bpl
    movq	(%rdi), %rcx
    movq	8(%rdi), %rdx
    movq	16(%rdi), %r8
    movq	24(%rdi), %rdi
    shlq	$6, %rsi
    leaq	-64(%rsi), %r10
    xorl	%r11d, %r11d
    movzbl	296(%rsp), %ebx
    .p2align	4
.LBB15_1:
    movups	(%rcx,%r11), %xmm5
    movdqu	16(%rcx,%r11), %xmm13
    movups	32(%rcx,%r11), %xmm2
    movaps	%xmm2, -64(%rsp)
    movups	(%rdx,%r11), %xmm10
    movdqu	16(%rdx,%r11), %xmm9
    movups	32(%rdx,%r11), %xmm2
    movaps	%xmm2, -80(%rsp)
    movups	(%r8,%r11), %xmm7
    movups	16(%r8,%r11), %xmm2
    movaps	%xmm2, -112(%rsp)
    movups	32(%r8,%r11), %xmm2
    movaps	%xmm2, -128(%rsp)
    movups	(%rdi,%r11), %xmm11
    movups	16(%rdi,%r11), %xmm12
    movaps	%xmm5, %xmm2
    unpcklps	%xmm10, %xmm2
    movaps	%xmm2, -48(%rsp)
    unpckhps	%xmm10, %xmm5
    movaps	%xmm5, (%rsp)
    movaps	%xmm7, %xmm2
    unpcklps	%xmm11, %xmm2
    movaps	%xmm2, 192(%rsp)
    unpckhps	%xmm11, %xmm7
    movaps	%xmm7, 240(%rsp)
    movdqa	%xmm13, %xmm2
    punpckldq	%xmm9, %xmm2
    movdqa	%xmm2, -32(%rsp)
    punpckhdq	%xmm9, %xmm13
    movaps	-112(%rsp), %xmm2
    movaps	%xmm2, %xmm5
    unpckhps	%xmm12, %xmm2
    movaps	%xmm2, -112(%rsp)
    unpcklps	%xmm12, %xmm5
    movaps	%xmm5, -96(%rsp)
    movaps	-64(%rsp), %xmm5
    movaps	%xmm5, %xmm2
    movaps	-80(%rsp), %xmm7
    unpcklps	%xmm7, %xmm2
    unpckhps	%xmm7, %xmm5
    movaps	%xmm5, -64(%rsp)
    movups	32(%rdi,%r11), %xmm9
    movaps	-128(%rsp), %xmm5
    movaps	%xmm5, %xmm10
    unpcklps	%xmm9, %xmm10
    unpckhps	%xmm9, %xmm5
    movaps	%xmm5, -128(%rsp)
    movups	48(%rcx,%r11), %xmm7
    movups	48(%rdx,%r11), %xmm9
    movaps	%xmm7, %xmm5
    unpckhps	%xmm9, %xmm7
    unpcklps	%xmm9, %xmm5
    movaps	%xmm5, -16(%rsp)
    movups	48(%r8,%r11), %xmm9
    movups	48(%rdi,%r11), %xmm11
    movaps	%xmm9, %xmm12
    unpcklps	%xmm11, %xmm12
    unpckhps	%xmm11, %xmm9
    movdqa	%xmm13, %xmm11
    movdqa	-112(%rsp), %xmm5
    punpckhqdq	%xmm5, %xmm13
    movdqa	%xmm13, 96(%rsp)
    punpcklqdq	%xmm5, %xmm11
    movdqa	%xmm11, 160(%rsp)
    movaps	%xmm2, %xmm5
    movlhps	%xmm10, %xmm5
    movaps	%xmm5, 80(%rsp)
    unpckhpd	%xmm10, %xmm2
    movaps	%xmm2, 48(%rsp)
    movaps	-64(%rsp), %xmm2
    movaps	%xmm2, %xmm5
    movaps	-128(%rsp), %xmm10
    movlhps	%xmm10, %xmm5
    movaps	%xmm5, 128(%rsp)
    unpckhpd	%xmm10, %xmm2
    movaps	%xmm2, -64(%rsp)
    movaps	%xmm7, %xmm2
    movlhps	%xmm9, %xmm2
    movaps	%xmm2, 64(%rsp)
    unpckhpd	%xmm9, %xmm7
    movaps	%xmm7, 32(%rsp)
    movaps	-16(%rsp), %xmm2
    movaps	%xmm2, %xmm5
    unpckhpd	%xmm12, %xmm2
    movaps	%xmm2, -16(%rsp)
    movlhps	%xmm12, %xmm5
    movaps	%xmm5, 112(%rsp)
    movaps	-32(%rsp), %xmm5
    movaps	%xmm5, %xmm2
    movaps	-96(%rsp), %xmm7
    unpckhpd	%xmm7, %xmm2
    movaps	%xmm2, 16(%rsp)
    movlhps	%xmm7, %xmm5
    movaps	%xmm5, -32(%rsp)
    cmpq	%r11, %r10
    movl	$0, %r14d
    cmovel	%ebx, %r14d
    orb	%bpl, %r14b
    movzbl	%r14b, %ebp
    paddd	%xmm3, %xmm8
    movd	%ebp, %xmm2
    pshufd	$0, %xmm2, %xmm10
    paddd	%xmm11, %xmm8
    pxor	%xmm8, %xmm10
    movdqa	%xmm8, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm10
    pblendw	$85, %xmm2, %xmm10
    movdqa	-48(%rsp), %xmm2
    punpcklqdq	192(%rsp), %xmm2
    movdqa	%xmm2, 176(%rsp)
    paddd	%xmm0, %xmm14
    paddd	%xmm2, %xmm14
    movdqa	%xmm14, %xmm12
    pxor	224(%rsp), %xmm12
    movdqa	.LCPI15_0(%rip), %xmm13
    pshufb	%xmm13, %xmm12
    movdqa	%xmm12, %xmm5
    paddd	.LCPI15_1(%rip), %xmm5
    movdqa	%xmm5, -128(%rsp)
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    movdqa	(%rsp), %xmm5
    movdqa	%xmm5, %xmm2
    movdqa	240(%rsp), %xmm7
    punpcklqdq	%xmm7, %xmm2
    movdqa	%xmm2, 144(%rsp)
    paddd	%xmm4, %xmm6
    paddd	%xmm2, %xmm6
    movdqa	%xmm6, %xmm11
    pxor	208(%rsp), %xmm11
    pshufb	%xmm13, %xmm11
    movdqa	%xmm11, %xmm2
    paddd	.LCPI15_2(%rip), %xmm2
    movdqa	%xmm2, -96(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm1, %xmm15
    paddd	-32(%rsp), %xmm15
    movdqa	%xmm15, %xmm9
    pshufb	%xmm13, %xmm9
    pxor	.LCPI15_3(%rip), %xmm9
    movdqa	%xmm9, %xmm13
    paddd	.LCPI15_4(%rip), %xmm13
    pxor	%xmm13, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    movdqa	%xmm10, %xmm2
    paddd	.LCPI15_5(%rip), %xmm2
    movdqa	%xmm2, -80(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    movdqa	-48(%rsp), %xmm2
    punpckhqdq	192(%rsp), %xmm2
    movdqa	%xmm2, -48(%rsp)
    punpckhqdq	%xmm7, %xmm5
    movdqa	%xmm5, (%rsp)
    paddd	%xmm2, %xmm14
    paddd	%xmm0, %xmm14
    movdqa	.LCPI15_6(%rip), %xmm7
    pshufb	%xmm7, %xmm12
    movdqa	%xmm14, %xmm2
    pshufb	%xmm7, %xmm2
    pxor	%xmm2, %xmm12
    paddd	%xmm5, %xmm6
    paddd	%xmm4, %xmm6
    movdqa	%xmm6, %xmm2
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm11
    pxor	%xmm2, %xmm11
    paddd	96(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm7, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm7, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    movdqa	-96(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -96(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    paddd	16(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    pxor	%xmm15, %xmm9
    pshufb	%xmm7, %xmm9
    movdqa	%xmm13, %xmm7
    paddd	%xmm9, %xmm7
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    movdqa	-80(%rsp), %xmm5
    paddd	%xmm10, %xmm5
    pxor	%xmm5, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	80(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm13
    pshufb	%xmm13, %xmm2
    pshufb	%xmm13, %xmm10
    pxor	%xmm2, %xmm10
    paddd	128(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm13, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm13, %xmm2
    pxor	%xmm2, %xmm12
    paddd	112(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm13, %xmm2
    pshufb	%xmm13, %xmm11
    pxor	%xmm2, %xmm11
    paddd	64(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm13, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm13, %xmm2
    pxor	%xmm2, %xmm9
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm5
    movdqa	%xmm5, -80(%rsp)
    pxor	%xmm5, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm13
    paddd	%xmm11, %xmm13
    pxor	%xmm13, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    movdqa	-96(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -96(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	48(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	-64(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	-16(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	32(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    paddd	%xmm10, %xmm7
    movdqa	%xmm7, -112(%rsp)
    pxor	%xmm7, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    movdqa	-80(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -80(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	%xmm13, %xmm7
    paddd	%xmm11, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    movdqa	-96(%rsp), %xmm5
    paddd	%xmm9, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	144(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm13
    pshufb	%xmm13, %xmm2
    pshufb	%xmm13, %xmm12
    pxor	%xmm2, %xmm12
    paddd	(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm13, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm13, %xmm2
    pxor	%xmm2, %xmm11
    paddd	96(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm13, %xmm2
    pshufb	%xmm13, %xmm9
    pxor	%xmm2, %xmm9
    paddd	-32(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm13, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm13, %xmm2
    pxor	%xmm2, %xmm10
    paddd	%xmm12, %xmm7
    movdqa	%xmm7, -128(%rsp)
    pxor	%xmm7, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    movdqa	%xmm5, %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -96(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm13
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    movdqa	-80(%rsp), %xmm7
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	160(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm12
    pxor	%xmm2, %xmm12
    paddd	128(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm5, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm11
    paddd	176(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm9
    pxor	%xmm2, %xmm9
    paddd	-16(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm5, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    movdqa	-96(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -96(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	-48(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	112(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	48(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	32(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    paddd	%xmm10, %xmm13
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    movdqa	-96(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -96(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	-64(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	16(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	64(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	80(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    paddd	%xmm10, %xmm13
    movdqa	%xmm13, -112(%rsp)
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    movdqa	-96(%rsp), %xmm13
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm12
    pxor	%xmm2, %xmm12
    paddd	128(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm5, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm11
    paddd	-16(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm9
    pxor	%xmm2, %xmm9
    paddd	96(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm5, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm11, %xmm13
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	-32(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm12
    pxor	%xmm2, %xmm12
    paddd	112(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm5, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm11
    paddd	144(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm9
    pxor	%xmm2, %xmm9
    paddd	64(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm5, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm11, %xmm13
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	160(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	48(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	-64(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	80(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm10, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	16(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	176(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	32(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	-48(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm10, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	128(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm12
    pxor	%xmm2, %xmm12
    paddd	112(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm5, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm11
    paddd	64(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm9
    pxor	%xmm2, %xmm9
    paddd	-16(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm5, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm11, %xmm13
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	96(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm12
    pxor	%xmm2, %xmm12
    paddd	48(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm5, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm11
    paddd	(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm9
    pxor	%xmm2, %xmm9
    paddd	32(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm5, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm11, %xmm13
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	-32(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	-64(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	16(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	-48(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm10, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	176(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	144(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	80(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	160(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm10, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	112(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm12
    pxor	%xmm2, %xmm12
    paddd	48(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm5, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm11
    paddd	32(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm9
    pxor	%xmm2, %xmm9
    paddd	64(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm5, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm11, %xmm13
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	-16(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm12
    pxor	%xmm2, %xmm12
    paddd	-64(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm5, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm11
    paddd	128(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm9
    pxor	%xmm2, %xmm9
    paddd	80(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm5, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm11, %xmm13
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	96(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	16(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	176(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	160(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm10, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	144(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	-48(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	-32(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm10, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm7
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    paddd	48(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm12
    pxor	%xmm2, %xmm12
    paddd	-64(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm5, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm11
    paddd	80(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm9
    pxor	%xmm2, %xmm9
    paddd	32(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm5, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm11, %xmm13
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$20, %xmm4
    psrld	$12, %xmm2
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$20, %xmm3
    psrld	$12, %xmm2
    por	%xmm2, %xmm3
    paddd	64(%rsp), %xmm14
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm12
    pxor	%xmm2, %xmm12
    paddd	16(%rsp), %xmm6
    paddd	%xmm4, %xmm6
    pshufb	%xmm5, %xmm11
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm11
    paddd	112(%rsp), %xmm15
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm9
    pxor	%xmm2, %xmm9
    paddd	-48(%rsp), %xmm8
    paddd	%xmm3, %xmm8
    pshufb	%xmm5, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	%xmm11, %xmm13
    movdqa	%xmm13, -96(%rsp)
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm13
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm1
    movdqa	%xmm1, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm1
    por	%xmm2, %xmm1
    paddd	%xmm10, %xmm7
    pxor	%xmm7, %xmm3
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    paddd	-16(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm5
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm10
    pxor	%xmm2, %xmm10
    paddd	176(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm5, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm12
    paddd	144(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm5, %xmm2
    pshufb	%xmm5, %xmm11
    pxor	%xmm2, %xmm11
    paddd	-32(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm5, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm5, %xmm2
    pxor	%xmm2, %xmm9
    paddd	%xmm10, %xmm13
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    paddd	%xmm12, %xmm7
    movdqa	%xmm7, -80(%rsp)
    pxor	%xmm7, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    movdqa	-96(%rsp), %xmm5
    paddd	%xmm9, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm2
    pslld	$20, %xmm0
    psrld	$12, %xmm2
    por	%xmm2, %xmm0
    paddd	(%rsp), %xmm14
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm7
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm10
    pxor	%xmm2, %xmm10
    paddd	128(%rsp), %xmm6
    paddd	%xmm1, %xmm6
    pshufb	%xmm7, %xmm12
    movdqa	%xmm6, %xmm2
    pshufb	%xmm7, %xmm2
    pxor	%xmm2, %xmm12
    paddd	160(%rsp), %xmm15
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm11
    pxor	%xmm2, %xmm11
    paddd	96(%rsp), %xmm8
    paddd	%xmm0, %xmm8
    pshufb	%xmm7, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm7, %xmm2
    pxor	%xmm2, %xmm9
    paddd	%xmm10, %xmm13
    movdqa	%xmm13, -112(%rsp)
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    movdqa	-80(%rsp), %xmm2
    paddd	%xmm12, %xmm2
    movdqa	%xmm2, -80(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    paddd	-64(%rsp), %xmm14
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	16(%rsp), %xmm6
    paddd	-48(%rsp), %xmm15
    movdqa	%xmm5, %xmm13
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	80(%rsp), %xmm8
    paddd	%xmm4, %xmm6
    movdqa	%xmm6, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm7
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm11
    pxor	%xmm2, %xmm11
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm9
    pxor	%xmm2, %xmm9
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm12
    pxor	%xmm2, %xmm12
    movdqa	%xmm12, %xmm5
    paddd	%xmm3, %xmm8
    pshufb	%xmm7, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm7, %xmm2
    pxor	%xmm2, %xmm10
    paddd	%xmm11, %xmm13
    movdqa	%xmm13, -96(%rsp)
    pxor	%xmm13, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    movdqa	-112(%rsp), %xmm13
    paddd	%xmm9, %xmm13
    pxor	%xmm13, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$20, %xmm1
    psrld	$12, %xmm2
    por	%xmm2, %xmm1
    paddd	32(%rsp), %xmm14
    movdqa	-80(%rsp), %xmm12
    paddd	%xmm10, %xmm12
    pxor	%xmm12, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    paddd	176(%rsp), %xmm6
    paddd	48(%rsp), %xmm15
    movdqa	-128(%rsp), %xmm2
    paddd	%xmm5, %xmm2
    movdqa	%xmm2, -128(%rsp)
    pxor	%xmm2, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	160(%rsp), %xmm8
    paddd	%xmm4, %xmm6
    movdqa	%xmm6, %xmm2
    movdqa	.LCPI15_6(%rip), %xmm7
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm11
    pxor	%xmm2, %xmm11
    paddd	%xmm1, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm9
    pxor	%xmm2, %xmm9
    paddd	%xmm0, %xmm14
    movdqa	%xmm14, %xmm2
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm5
    pxor	%xmm2, %xmm5
    paddd	%xmm3, %xmm8
    pshufb	%xmm7, %xmm10
    movdqa	%xmm8, %xmm2
    pshufb	%xmm7, %xmm2
    pxor	%xmm2, %xmm10
    movdqa	-96(%rsp), %xmm2
    paddd	%xmm11, %xmm2
    movdqa	%xmm2, -96(%rsp)
    pxor	%xmm2, %xmm4
    movdqa	%xmm4, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm4
    por	%xmm2, %xmm4
    movdqa	%xmm13, %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -112(%rsp)
    pxor	%xmm2, %xmm1
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    paddd	64(%rsp), %xmm14
    paddd	%xmm10, %xmm12
    pxor	%xmm12, %xmm3
    movdqa	%xmm3, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm3
    por	%xmm2, %xmm3
    paddd	144(%rsp), %xmm6
    paddd	(%rsp), %xmm15
    movdqa	-128(%rsp), %xmm13
    paddd	%xmm5, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$7, %xmm2
    pslld	$25, %xmm0
    por	%xmm2, %xmm0
    paddd	96(%rsp), %xmm8
    paddd	%xmm4, %xmm14
    movdqa	%xmm14, %xmm2
    movdqa	.LCPI15_0(%rip), %xmm7
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm10
    pxor	%xmm2, %xmm10
    paddd	%xmm1, %xmm6
    movdqa	%xmm6, %xmm2
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm5
    pxor	%xmm2, %xmm5
    paddd	%xmm3, %xmm15
    movdqa	%xmm15, %xmm2
    pshufb	%xmm7, %xmm2
    pshufb	%xmm7, %xmm11
    pxor	%xmm2, %xmm11
    paddd	%xmm0, %xmm8
    pshufb	%xmm7, %xmm9
    movdqa	%xmm8, %xmm2
    pshufb	%xmm7, %xmm2
    pxor	%xmm2, %xmm9
    paddd	128(%rsp), %xmm14
    paddd	112(%rsp), %xmm6
    movdqa	-112(%rsp), %xmm7
    paddd	%xmm10, %xmm7
    movdqa	%xmm7, -112(%rsp)
    paddd	%xmm5, %xmm12
    movdqa	%xmm12, -80(%rsp)
    paddd	%xmm11, %xmm13
    movdqa	-96(%rsp), %xmm2
    paddd	%xmm9, %xmm2
    movdqa	%xmm2, -96(%rsp)
    pxor	%xmm7, %xmm4
    pxor	%xmm12, %xmm1
    pxor	%xmm13, %xmm3
    paddd	-32(%rsp), %xmm15
    pxor	%xmm2, %xmm0
    movdqa	%xmm1, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm1
    por	%xmm2, %xmm1
    movdqa	%xmm4, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm4
    por	%xmm2, %xmm4
    movdqa	%xmm3, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm3
    por	%xmm2, %xmm3
    movdqa	%xmm0, %xmm2
    psrld	$12, %xmm2
    pslld	$20, %xmm0
    por	%xmm2, %xmm0
    paddd	-16(%rsp), %xmm8
    movdqa	%xmm14, %xmm2
    movdqa	%xmm15, %xmm12
    paddd	%xmm4, %xmm2
    paddd	%xmm3, %xmm12
    movdqa	%xmm8, %xmm7
    paddd	%xmm0, %xmm7
    movdqa	%xmm12, %xmm8
    movdqa	.LCPI15_6(%rip), %xmm15
    pshufb	%xmm15, %xmm8
    pshufb	%xmm15, %xmm11
    pxor	%xmm8, %xmm11
    paddd	%xmm11, %xmm13
    movdqa	%xmm13, %xmm14
    pxor	%xmm2, %xmm14
    pshufb	%xmm15, %xmm2
    pshufb	%xmm15, %xmm10
    pxor	%xmm2, %xmm10
    movdqa	%xmm7, %xmm2
    pshufb	%xmm15, %xmm2
    pshufb	%xmm15, %xmm9
    pxor	%xmm2, %xmm9
    movdqa	%xmm6, %xmm2
    paddd	%xmm1, %xmm2
    movdqa	-96(%rsp), %xmm8
    paddd	%xmm9, %xmm8
    pxor	%xmm13, %xmm3
    movdqa	%xmm8, %xmm6
    pxor	%xmm2, %xmm6
    pshufb	%xmm15, %xmm2
    pshufb	%xmm15, %xmm5
    pxor	%xmm2, %xmm5
    movdqa	-112(%rsp), %xmm15
    paddd	%xmm10, %xmm15
    movdqa	-80(%rsp), %xmm13
    paddd	%xmm5, %xmm13
    pxor	%xmm15, %xmm4
    pxor	%xmm13, %xmm1
    pxor	%xmm8, %xmm0
    movdqa	%xmm4, %xmm2
    pslld	$25, %xmm4
    psrld	$7, %xmm2
    por	%xmm2, %xmm4
    movdqa	%xmm1, %xmm2
    pslld	$25, %xmm1
    psrld	$7, %xmm2
    por	%xmm2, %xmm1
    movdqa	%xmm3, %xmm2
    pslld	$25, %xmm3
    psrld	$7, %xmm2
    por	%xmm2, %xmm3
    movdqa	%xmm0, %xmm2
    pslld	$25, %xmm0
    psrld	$7, %xmm2
    por	%xmm2, %xmm0
    pxor	%xmm12, %xmm15
    movdqa	%xmm13, %xmm8
    pxor	%xmm7, %xmm8
    pxor	%xmm5, %xmm0
    pxor	%xmm11, %xmm4
    pxor	%xmm9, %xmm1
    pxor	%xmm10, %xmm3
    prefetcht0	256(%rcx,%r11)
    prefetcht0	256(%rdx,%r11)
    prefetcht0	256(%r8,%r11)
    prefetcht0	256(%rdi,%r11)
    addq	$64, %r11
    movl	%r9d, %ebp
    cmpq	%r11, %rsi
    jne	.LBB15_1
    movdqa	%xmm14, %xmm2
    punpckldq	%xmm6, %xmm2
    punpckhdq	%xmm6, %xmm14
    movdqa	%xmm15, %xmm5
    punpckldq	%xmm8, %xmm5
    punpckhdq	%xmm8, %xmm15
    movdqa	%xmm2, %xmm6
    punpcklqdq	%xmm5, %xmm6
    punpckhqdq	%xmm5, %xmm2
    movdqa	%xmm14, %xmm5
    punpcklqdq	%xmm15, %xmm5
    punpckhqdq	%xmm15, %xmm14
    movdqa	%xmm0, %xmm7
    punpckldq	%xmm4, %xmm7
    punpckhdq	%xmm4, %xmm0
    movdqa	%xmm1, %xmm4
    punpckldq	%xmm3, %xmm4
    punpckhdq	%xmm3, %xmm1
    movdqa	%xmm7, %xmm3
    punpcklqdq	%xmm4, %xmm3
    punpckhqdq	%xmm4, %xmm7
    movdqa	%xmm0, %xmm4
    punpcklqdq	%xmm1, %xmm4
    punpckhqdq	%xmm1, %xmm0
    movdqu	%xmm6, (%rax)
    movdqu	%xmm3, 16(%rax)
    movdqu	%xmm2, 32(%rax)
    movdqu	%xmm7, 48(%rax)
    movdqu	%xmm5, 64(%rax)
    movdqu	%xmm4, 80(%rax)
    movdqu	%xmm14, 96(%rax)
    movdqu	%xmm0, 112(%rax)
    addq	$256, %rsp
    .cfi_def_cfa_offset 32
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end15:
    .size	_RNvNtCs20BMoXMH99Z_6blake35sse415hash4, .Lfunc_end15-_RNvNtCs20BMoXMH99Z_6blake35sse415hash4
    .cfi_endproc

    .section	.rodata.cst32,"aM",@progbits,32
    .p2align	5, 0x0
.LCPI16_0:
    .quad	2
    .quad	3
    .quad	4
    .quad	5
.LCPI16_2:
    .byte	2
    .byte	3
    .byte	0
    .byte	1
    .byte	6
    .byte	7
    .byte	4
    .byte	5
    .byte	10
    .byte	11
    .byte	8
    .byte	9
    .byte	14
    .byte	15
    .byte	12
    .byte	13
    .byte	18
    .byte	19
    .byte	16
    .byte	17
    .byte	22
    .byte	23
    .byte	20
    .byte	21
    .byte	26
    .byte	27
    .byte	24
    .byte	25
    .byte	30
    .byte	31
    .byte	28
    .byte	29
.LCPI16_8:
    .byte	1
    .byte	2
    .byte	3
    .byte	0
    .byte	5
    .byte	6
    .byte	7
    .byte	4
    .byte	9
    .byte	10
    .byte	11
    .byte	8
    .byte	13
    .byte	14
    .byte	15
    .byte	12
    .byte	17
    .byte	18
    .byte	19
    .byte	16
    .byte	21
    .byte	22
    .byte	23
    .byte	20
    .byte	25
    .byte	26
    .byte	27
    .byte	24
    .byte	29
    .byte	30
    .byte	31
    .byte	28
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0
.LCPI16_1:
    .quad	6
    .quad	7
    .section	.rodata.cst4,"aM",@progbits,4
    .p2align	2, 0x0
.LCPI16_3:
    .long	1779033703
.LCPI16_4:
    .long	3144134277
.LCPI16_5:
    .long	4194304
.LCPI16_6:
    .long	1013904242
.LCPI16_7:
    .long	2773480762
    .section	.text._RNvNtCs20BMoXMH99Z_6blake34avx25hash8,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs20BMoXMH99Z_6blake34avx25hash8,@function
_RNvNtCs20BMoXMH99Z_6blake34avx25hash8:
.Lfunc_begin16:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    subq	$936, %rsp
    .cfi_def_cfa_offset 992
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    vmovd	%ecx, %xmm1
    xorb	$1, %cl
    vpbroadcastd	%xmm1, %xmm1
    vpslld	$31, %xmm1, %xmm2
    vpsrad	$31, %xmm2, %xmm2
    vpmovsxdq	%xmm2, %ymm2
    vpandn	.LCPI16_0(%rip), %ymm2, %ymm2
    vpsllq	$63, %xmm1, %xmm1
    vpxor	%xmm3, %xmm3, %xmm3
    vpcmpgtq	%xmm1, %xmm3, %xmm1
    vpandn	.LCPI16_1(%rip), %xmm1, %xmm1
    vmovq	%rdx, %xmm3
    vpbroadcastq	%xmm3, %ymm3
    vpaddq	%ymm3, %ymm2, %ymm2
    vextracti128	$1, %ymm2, %xmm4
    movzbl	%cl, %ecx
    vmovd	%ecx, %xmm5
    vpslldq	$8, %xmm5, %xmm5
    vinserti128	$1, %xmm1, %ymm5, %ymm1
    vpaddq	%ymm1, %ymm3, %ymm1
    vpblendd	$12, %xmm1, %xmm3, %xmm3
    vperm2i128	$49, %ymm1, %ymm2, %ymm5
    vinserti128	$1, %xmm2, %ymm1, %ymm6
    vshufps	$136, %ymm5, %ymm6, %ymm5
    vpermpd	$216, %ymm5, %ymm5
    vmovups	%ymm5, 896(%rsp)
    vshufps	$221, %xmm2, %xmm3, %xmm2
    vpshufd	$221, %xmm4, %xmm3
    vinsertf128	$1, %xmm3, %ymm2, %ymm2
    vpshufd	$212, %ymm1, %ymm1
    vblendps	$192, %ymm1, %ymm2, %ymm1
    vmovups	%ymm1, 864(%rsp)
    vpshufd	$255, %ymm0, %ymm1
    vpermq	$170, %ymm1, %ymm7
    vpshufd	$170, %ymm0, %ymm1
    vpermq	$170, %ymm1, %ymm8
    vpshufd	$85, %ymm0, %ymm1
    vpermq	$170, %ymm1, %ymm5
    vextracti128	$1, %ymm0, %xmm1
    vpbroadcastd	%xmm1, %ymm6
    vmovq	%xmm0, %rcx
    vpextrq	$1, %xmm0, %rdx
    shrq	$32, %rdx
    vmovd	%edx, %xmm1
    vpbroadcastd	%xmm1, %ymm4
    vpshufd	$238, %xmm0, %xmm1
    vpbroadcastd	%xmm1, %ymm11
    shrq	$32, %rcx
    vmovd	%ecx, %xmm1
    vpbroadcastd	%xmm1, %ymm13
    vpbroadcastd	%xmm0, %ymm0
    vmovdqu	%ymm0, (%rsp)
    orl	%r8d, %r9d
    movq	(%rdi), %rcx
    movq	8(%rdi), %rdx
    movq	16(%rdi), %r10
    movq	24(%rdi), %r11
    movq	32(%rdi), %rbx
    movq	40(%rdi), %r14
    movq	48(%rdi), %r15
    movq	56(%rdi), %rdi
    shlq	$6, %rsi
    leaq	-64(%rsi), %r12
    xorl	%r13d, %r13d
    movzbl	992(%rsp), %ebp
    vbroadcastss	.LCPI16_3(%rip), %ymm0
    vmovups	%ymm0, 832(%rsp)
    vbroadcastss	.LCPI16_4(%rip), %ymm0
    vmovups	%ymm0, 800(%rsp)
    vbroadcastss	.LCPI16_5(%rip), %ymm0
    vmovups	%ymm0, 768(%rsp)
    vbroadcastss	.LCPI16_6(%rip), %ymm0
    vmovups	%ymm0, 736(%rsp)
    vpbroadcastd	.LCPI16_7(%rip), %ymm0
    vmovdqu	%ymm0, 704(%rsp)
    .p2align	4
.LBB16_1:
    vmovdqu	%ymm5, 96(%rsp)
    vmovdqu	%ymm11, -96(%rsp)
    vmovdqu	%ymm13, -128(%rsp)
    vmovdqu	%ymm7, -64(%rsp)
    vmovdqu	%ymm4, 32(%rsp)
    vmovdqu	%ymm6, 64(%rsp)
    vmovdqu	%ymm8, -32(%rsp)
    vmovdqu	(%rcx,%r13), %ymm0
    vmovdqu	(%rdx,%r13), %ymm1
    vmovdqu	(%r10,%r13), %ymm3
    vmovdqu	(%r11,%r13), %ymm4
    vmovdqu	(%rbx,%r13), %ymm6
    vmovdqu	(%r14,%r13), %ymm7
    vmovdqu	(%r15,%r13), %ymm8
    vpunpckldq	%ymm1, %ymm0, %ymm12
    vpunpckhdq	%ymm1, %ymm0, %ymm0
    vpunpckldq	%ymm4, %ymm3, %ymm1
    vpunpckhdq	%ymm4, %ymm3, %ymm13
    vpunpckldq	%ymm7, %ymm6, %ymm10
    vpunpckhdq	%ymm7, %ymm6, %ymm4
    vmovdqu	(%rdi,%r13), %ymm3
    vpunpckldq	%ymm3, %ymm8, %ymm7
    vpunpckhdq	%ymm3, %ymm8, %ymm8
    vpunpcklqdq	%ymm1, %ymm12, %ymm6
    vpunpckhqdq	%ymm1, %ymm12, %ymm3
    vpunpcklqdq	%ymm13, %ymm0, %ymm1
    vpunpckhqdq	%ymm13, %ymm0, %ymm0
    vmovdqu	%ymm0, 480(%rsp)
    vpunpcklqdq	%ymm7, %ymm10, %ymm12
    vpunpckhqdq	%ymm7, %ymm10, %ymm7
    vmovups	32(%rcx,%r13), %ymm10
    vmovups	32(%rdx,%r13), %ymm13
    vunpcklps	%ymm13, %ymm10, %ymm9
    vunpckhps	%ymm13, %ymm10, %ymm10
    vmovups	32(%r10,%r13), %ymm13
    vmovups	32(%r11,%r13), %ymm11
    vunpcklps	%ymm11, %ymm13, %ymm2
    vunpckhps	%ymm11, %ymm13, %ymm11
    vmovups	32(%rbx,%r13), %ymm13
    vmovups	32(%r14,%r13), %ymm14
    vunpcklps	%ymm14, %ymm13, %ymm5
    vunpckhps	%ymm14, %ymm13, %ymm13
    vmovups	32(%r15,%r13), %ymm14
    vmovups	32(%rdi,%r13), %ymm15
    vunpcklps	%ymm15, %ymm14, %ymm0
    vunpckhps	%ymm15, %ymm14, %ymm14
    vpunpcklqdq	%ymm8, %ymm4, %ymm15
    vpunpckhqdq	%ymm8, %ymm4, %ymm4
    vunpcklpd	%ymm2, %ymm9, %ymm8
    vunpckhpd	%ymm2, %ymm9, %ymm2
    vinserti128	$1, %xmm12, %ymm6, %ymm9
    vmovdqu	%ymm9, 352(%rsp)
    vperm2i128	$49, %ymm12, %ymm6, %ymm6
    vmovdqu	%ymm6, 608(%rsp)
    vunpcklpd	%ymm11, %ymm10, %ymm6
    vunpckhpd	%ymm11, %ymm10, %ymm9
    vinserti128	$1, %xmm7, %ymm3, %ymm10
    vmovdqu	%ymm10, 256(%rsp)
    vperm2i128	$49, %ymm7, %ymm3, %ymm3
    vmovdqu	%ymm3, 224(%rsp)
    vunpcklpd	%ymm0, %ymm5, %ymm3
    vunpckhpd	%ymm0, %ymm5, %ymm0
    vinserti128	$1, %xmm15, %ymm1, %ymm7
    vmovdqu	%ymm7, 640(%rsp)
    vperm2i128	$49, %ymm15, %ymm1, %ymm11
    vmovdqu	%ymm11, 512(%rsp)
    vunpcklpd	%ymm14, %ymm13, %ymm1
    vunpckhpd	%ymm14, %ymm13, %ymm5
    vmovdqu	480(%rsp), %ymm12
    vinserti128	$1, %xmm4, %ymm12, %ymm10
    vmovdqu	%ymm10, 416(%rsp)
    vperm2i128	$49, %ymm4, %ymm12, %ymm4
    vmovdqu	%ymm4, 448(%rsp)
    vinsertf128	$1, %xmm3, %ymm8, %ymm4
    vmovups	%ymm4, 192(%rsp)
    vperm2f128	$49, %ymm3, %ymm8, %ymm3
    vmovups	%ymm3, 576(%rsp)
    vinsertf128	$1, %xmm0, %ymm2, %ymm3
    vmovups	%ymm3, 320(%rsp)
    vperm2f128	$49, %ymm0, %ymm2, %ymm0
    vmovups	%ymm0, 480(%rsp)
    vinsertf128	$1, %xmm1, %ymm6, %ymm0
    vmovups	%ymm0, 544(%rsp)
    vperm2f128	$49, %ymm1, %ymm6, %ymm0
    vmovups	%ymm0, 384(%rsp)
    vinsertf128	$1, %xmm5, %ymm9, %ymm0
    vmovups	%ymm0, 160(%rsp)
    vperm2f128	$49, %ymm5, %ymm9, %ymm0
    vmovups	%ymm0, 288(%rsp)
    cmpq	%r13, %r12
    movl	$0, %eax
    cmovel	%ebp, %eax
    orb	%r9b, %al
    movzbl	%al, %eax
    vmovd	%eax, %xmm0
    vpbroadcastd	%xmm0, %ymm0
    vmovdqu	-64(%rsp), %ymm5
    vpaddd	32(%rsp), %ymm5, %ymm1
    vpaddd	%ymm1, %ymm11, %ymm2
    vpxor	%ymm0, %ymm2, %ymm0
    vpslld	$16, %ymm0, %ymm0
    vpsrld	$16, %ymm2, %ymm1
    vpblendw	$170, %ymm0, %ymm1, %ymm14
    vmovdqu	64(%rsp), %ymm3
    vpaddd	(%rsp), %ymm3, %ymm0
    vpaddd	352(%rsp), %ymm0, %ymm9
    vpxor	896(%rsp), %ymm9, %ymm0
    vmovdqa	.LCPI16_2(%rip), %ymm8
    vpshufb	%ymm8, %ymm0, %ymm6
    vpaddd	832(%rsp), %ymm6, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm3, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm10
    vmovdqu	96(%rsp), %ymm3
    vpaddd	-128(%rsp), %ymm3, %ymm0
    vpaddd	%ymm7, %ymm0, %ymm0
    vpxor	864(%rsp), %ymm0, %ymm1
    vpshufb	%ymm8, %ymm1, %ymm13
    vpaddd	800(%rsp), %ymm13, %ymm1
    vmovdqu	%ymm1, 32(%rsp)
    vpxor	%ymm3, %ymm1, %ymm1
    vpsrld	$12, %ymm1, %ymm3
    vpslld	$20, %ymm1, %ymm1
    vpor	%ymm3, %ymm1, %ymm4
    vmovdqu	-32(%rsp), %ymm11
    vpaddd	-96(%rsp), %ymm11, %ymm1
    vpaddd	608(%rsp), %ymm1, %ymm12
    vpshufb	%ymm8, %ymm12, %ymm1
    vpxor	768(%rsp), %ymm1, %ymm8
    vpaddd	736(%rsp), %ymm8, %ymm1
    vmovdqu	%ymm1, -128(%rsp)
    vpxor	%ymm1, %ymm11, %ymm1
    vpsrld	$12, %ymm1, %ymm11
    vpslld	$20, %ymm1, %ymm1
    vpor	%ymm1, %ymm11, %ymm7
    vpaddd	704(%rsp), %ymm14, %ymm15
    vmovdqa	%ymm14, %ymm3
    vpxor	%ymm5, %ymm15, %ymm11
    vpsrld	$12, %ymm11, %ymm14
    vpslld	$20, %ymm11, %ymm11
    vpor	%ymm14, %ymm11, %ymm5
    vpaddd	256(%rsp), %ymm9, %ymm9
    vpaddd	%ymm10, %ymm9, %ymm14
    vmovdqa	.LCPI16_8(%rip), %ymm11
    vpshufb	%ymm11, %ymm6, %ymm6
    vpshufb	%ymm11, %ymm14, %ymm9
    vpxor	%ymm6, %ymm9, %ymm1
    vmovdqu	%ymm1, -64(%rsp)
    vpaddd	416(%rsp), %ymm0, %ymm0
    vpaddd	%ymm4, %ymm0, %ymm9
    vpshufb	%ymm11, %ymm13, %ymm0
    vpshufb	%ymm11, %ymm9, %ymm6
    vpxor	%ymm0, %ymm6, %ymm13
    vmovdqu	%ymm13, 672(%rsp)
    vpaddd	448(%rsp), %ymm2, %ymm0
    vpaddd	%ymm5, %ymm0, %ymm2
    vmovdqu	%ymm2, 64(%rsp)
    vpshufb	%ymm11, %ymm3, %ymm0
    vpshufb	%ymm11, %ymm2, %ymm2
    vpxor	%ymm0, %ymm2, %ymm6
    vpaddd	(%rsp), %ymm1, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm0, %ymm10, %ymm0
    vpsrld	$7, %ymm0, %ymm2
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm2, %ymm0, %ymm0
    vmovdqu	%ymm0, 128(%rsp)
    vpaddd	32(%rsp), %ymm13, %ymm0
    vmovdqu	%ymm0, -32(%rsp)
    vpxor	%ymm4, %ymm0, %ymm0
    vpsrld	$7, %ymm0, %ymm2
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm2, %ymm0, %ymm4
    vpaddd	224(%rsp), %ymm12, %ymm0
    vpaddd	%ymm7, %ymm0, %ymm12
    vpxor	%ymm8, %ymm12, %ymm0
    vpshufb	%ymm11, %ymm0, %ymm10
    vpaddd	-128(%rsp), %ymm10, %ymm3
    vpxor	%ymm7, %ymm3, %ymm1
    vpsrld	$7, %ymm1, %ymm2
    vpslld	$25, %ymm1, %ymm1
    vpor	%ymm2, %ymm1, %ymm11
    vpaddd	%ymm6, %ymm15, %ymm2
    vpxor	%ymm5, %ymm2, %ymm1
    vpsrld	$7, %ymm1, %ymm5
    vpslld	$25, %ymm1, %ymm1
    vpor	%ymm5, %ymm1, %ymm13
    vpaddd	192(%rsp), %ymm14, %ymm1
    vmovdqa	.LCPI16_2(%rip), %ymm0
    vpshufb	%ymm0, %ymm6, %ymm6
    vpaddd	%ymm1, %ymm4, %ymm5
    vpshufb	%ymm0, %ymm5, %ymm7
    vpxor	%ymm6, %ymm7, %ymm6
    vpaddd	544(%rsp), %ymm9, %ymm7
    vpaddd	%ymm7, %ymm11, %ymm1
    vmovdqu	%ymm1, -96(%rsp)
    vmovdqu	-64(%rsp), %ymm7
    vpshufb	%ymm0, %ymm7, %ymm7
    vpshufb	%ymm0, %ymm1, %ymm8
    vpxor	%ymm7, %ymm8, %ymm7
    vpaddd	576(%rsp), %ymm12, %ymm8
    vpaddd	%ymm8, %ymm13, %ymm1
    vmovdqu	%ymm1, 96(%rsp)
    vmovdqu	672(%rsp), %ymm8
    vpshufb	%ymm0, %ymm8, %ymm8
    vpshufb	%ymm0, %ymm1, %ymm9
    vpxor	%ymm8, %ymm9, %ymm14
    vmovdqu	64(%rsp), %ymm1
    vpaddd	384(%rsp), %ymm1, %ymm9
    vmovdqu	128(%rsp), %ymm1
    vpaddd	%ymm1, %ymm9, %ymm15
    vpshufb	%ymm0, %ymm10, %ymm9
    vpshufb	%ymm0, %ymm15, %ymm10
    vpxor	%ymm9, %ymm10, %ymm12
    vpaddd	%ymm3, %ymm6, %ymm0
    vmovdqu	%ymm0, -128(%rsp)
    vpxor	%ymm4, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm4
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm4, %ymm0, %ymm8
    vpaddd	%ymm2, %ymm7, %ymm0
    vmovdqu	%ymm0, 64(%rsp)
    vpxor	%ymm0, %ymm11, %ymm0
    vpsrld	$12, %ymm0, %ymm2
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm2, %ymm0, %ymm2
    vpaddd	(%rsp), %ymm14, %ymm3
    vpxor	%ymm3, %ymm13, %ymm0
    vmovdqa	%ymm3, %ymm13
    vpsrld	$12, %ymm0, %ymm3
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm3, %ymm0, %ymm10
    vpaddd	-32(%rsp), %ymm12, %ymm0
    vmovdqu	%ymm0, 32(%rsp)
    vpxor	%ymm1, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm3
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm3, %ymm0, %ymm9
    vpaddd	320(%rsp), %ymm5, %ymm0
    vmovdqa	.LCPI16_8(%rip), %ymm1
    vpshufb	%ymm1, %ymm6, %ymm3
    vpaddd	%ymm0, %ymm8, %ymm4
    vpshufb	%ymm1, %ymm4, %ymm0
    vpxor	%ymm3, %ymm0, %ymm5
    vmovdqu	%ymm5, -64(%rsp)
    vmovdqu	-96(%rsp), %ymm0
    vpaddd	160(%rsp), %ymm0, %ymm0
    vpaddd	%ymm2, %ymm0, %ymm3
    vmovdqu	%ymm3, -96(%rsp)
    vpshufb	%ymm1, %ymm7, %ymm0
    vpshufb	%ymm1, %ymm3, %ymm3
    vpxor	%ymm0, %ymm3, %ymm7
    vmovdqu	96(%rsp), %ymm0
    vpaddd	480(%rsp), %ymm0, %ymm3
    vpaddd	%ymm3, %ymm10, %ymm0
    vmovdqu	%ymm0, 96(%rsp)
    vpshufb	%ymm1, %ymm14, %ymm3
    vpshufb	%ymm1, %ymm0, %ymm6
    vpxor	%ymm3, %ymm6, %ymm11
    vpaddd	288(%rsp), %ymm15, %ymm3
    vpaddd	%ymm3, %ymm9, %ymm15
    vpshufb	%ymm1, %ymm12, %ymm3
    vpshufb	%ymm1, %ymm15, %ymm6
    vpxor	%ymm3, %ymm6, %ymm3
    vpaddd	-128(%rsp), %ymm5, %ymm1
    vmovdqu	%ymm1, (%rsp)
    vpxor	%ymm1, %ymm8, %ymm6
    vpsrld	$7, %ymm6, %ymm8
    vpslld	$25, %ymm6, %ymm6
    vpor	%ymm6, %ymm8, %ymm14
    vpaddd	64(%rsp), %ymm7, %ymm1
    vmovdqu	%ymm1, -32(%rsp)
    vpxor	%ymm2, %ymm1, %ymm2
    vpsrld	$7, %ymm2, %ymm6
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm6, %ymm2, %ymm0
    vpaddd	%ymm13, %ymm11, %ymm8
    vpxor	%ymm10, %ymm8, %ymm5
    vpsrld	$7, %ymm5, %ymm6
    vpslld	$25, %ymm5, %ymm5
    vpor	%ymm6, %ymm5, %ymm2
    vpaddd	32(%rsp), %ymm3, %ymm5
    vpxor	%ymm5, %ymm9, %ymm6
    vpsrld	$7, %ymm6, %ymm9
    vpslld	$25, %ymm6, %ymm6
    vpor	%ymm6, %ymm9, %ymm10
    vpaddd	640(%rsp), %ymm4, %ymm4
    vmovdqa	.LCPI16_2(%rip), %ymm9
    vpshufb	%ymm9, %ymm7, %ymm6
    vpaddd	%ymm4, %ymm10, %ymm12
    vpshufb	%ymm9, %ymm12, %ymm4
    vpxor	%ymm6, %ymm4, %ymm13
    vmovdqu	-96(%rsp), %ymm1
    vpaddd	416(%rsp), %ymm1, %ymm1
    vpaddd	%ymm1, %ymm14, %ymm4
    vmovdqu	%ymm4, 128(%rsp)
    vpshufb	%ymm9, %ymm11, %ymm1
    vpshufb	%ymm9, %ymm4, %ymm7
    vpxor	%ymm7, %ymm1, %ymm7
    vmovdqu	96(%rsp), %ymm1
    vpaddd	448(%rsp), %ymm1, %ymm1
    vpaddd	%ymm0, %ymm1, %ymm6
    vmovdqu	%ymm6, -128(%rsp)
    vmovdqa	%ymm0, %ymm4
    vpshufb	%ymm9, %ymm3, %ymm1
    vpshufb	%ymm9, %ymm6, %ymm3
    vmovdqa	%ymm9, %ymm11
    vpxor	%ymm1, %ymm3, %ymm9
    vpaddd	608(%rsp), %ymm15, %ymm1
    vpaddd	%ymm2, %ymm1, %ymm15
    vmovdqa	%ymm2, %ymm0
    vmovdqu	-64(%rsp), %ymm1
    vpshufb	%ymm11, %ymm1, %ymm1
    vpshufb	%ymm11, %ymm15, %ymm3
    vpxor	%ymm1, %ymm3, %ymm3
    vpaddd	%ymm8, %ymm13, %ymm1
    vmovdqu	%ymm1, -96(%rsp)
    vpxor	%ymm1, %ymm10, %ymm1
    vpsrld	$12, %ymm1, %ymm2
    vpslld	$20, %ymm1, %ymm1
    vpor	%ymm2, %ymm1, %ymm6
    vpaddd	%ymm7, %ymm5, %ymm1
    vmovdqu	%ymm1, 64(%rsp)
    vpxor	%ymm1, %ymm14, %ymm5
    vpsrld	$12, %ymm5, %ymm8
    vpslld	$20, %ymm5, %ymm5
    vpor	%ymm5, %ymm8, %ymm5
    vpaddd	(%rsp), %ymm9, %ymm1
    vmovdqu	%ymm1, 32(%rsp)
    vpxor	%ymm4, %ymm1, %ymm8
    vpsrld	$12, %ymm8, %ymm10
    vpslld	$20, %ymm8, %ymm8
    vpor	%ymm10, %ymm8, %ymm11
    vpaddd	-32(%rsp), %ymm3, %ymm1
    vmovdqu	%ymm1, -64(%rsp)
    vpxor	%ymm0, %ymm1, %ymm8
    vpsrld	$12, %ymm8, %ymm10
    vpslld	$20, %ymm8, %ymm8
    vpor	%ymm10, %ymm8, %ymm10
    vpaddd	512(%rsp), %ymm12, %ymm0
    vmovdqa	.LCPI16_8(%rip), %ymm1
    vpshufb	%ymm1, %ymm13, %ymm4
    vpaddd	%ymm6, %ymm0, %ymm14
    vpshufb	%ymm1, %ymm14, %ymm0
    vpxor	%ymm4, %ymm0, %ymm2
    vmovdqu	128(%rsp), %ymm0
    vpaddd	544(%rsp), %ymm0, %ymm0
    vpaddd	%ymm5, %ymm0, %ymm4
    vpshufb	%ymm1, %ymm7, %ymm0
    vpshufb	%ymm1, %ymm4, %ymm8
    vpxor	%ymm0, %ymm8, %ymm12
    vmovdqu	-128(%rsp), %ymm0
    vpaddd	352(%rsp), %ymm0, %ymm0
    vpaddd	%ymm0, %ymm11, %ymm8
    vpshufb	%ymm1, %ymm9, %ymm0
    vpshufb	%ymm1, %ymm8, %ymm9
    vpxor	%ymm0, %ymm9, %ymm9
    vmovdqu	%ymm9, 128(%rsp)
    vpaddd	480(%rsp), %ymm15, %ymm0
    vpaddd	%ymm0, %ymm10, %ymm7
    vpshufb	%ymm1, %ymm3, %ymm0
    vpshufb	%ymm1, %ymm7, %ymm3
    vpxor	%ymm0, %ymm3, %ymm13
    vpaddd	-96(%rsp), %ymm2, %ymm0
    vmovdqa	%ymm2, %ymm15
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm6, %ymm0, %ymm0
    vpsrld	$7, %ymm0, %ymm2
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm2, %ymm0, %ymm0
    vmovdqu	%ymm0, -128(%rsp)
    vpaddd	64(%rsp), %ymm12, %ymm0
    vmovdqu	%ymm0, -32(%rsp)
    vpxor	%ymm5, %ymm0, %ymm0
    vpsrld	$7, %ymm0, %ymm1
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm1
    vpaddd	32(%rsp), %ymm9, %ymm0
    vpxor	%ymm0, %ymm11, %ymm2
    vpsrld	$7, %ymm2, %ymm3
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm3, %ymm2, %ymm3
    vpaddd	-64(%rsp), %ymm13, %ymm11
    vpxor	%ymm10, %ymm11, %ymm2
    vpsrld	$7, %ymm2, %ymm5
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm5, %ymm2, %ymm9
    vpaddd	256(%rsp), %ymm14, %ymm2
    vmovdqa	.LCPI16_2(%rip), %ymm14
    vpshufb	%ymm14, %ymm13, %ymm5
    vpaddd	%ymm1, %ymm2, %ymm10
    vpshufb	%ymm14, %ymm10, %ymm13
    vpxor	%ymm5, %ymm13, %ymm5
    vpaddd	576(%rsp), %ymm4, %ymm6
    vpaddd	%ymm3, %ymm6, %ymm2
    vmovdqu	%ymm2, 96(%rsp)
    vpshufb	%ymm14, %ymm15, %ymm4
    vpshufb	%ymm14, %ymm2, %ymm6
    vpxor	%ymm4, %ymm6, %ymm6
    vpaddd	320(%rsp), %ymm8, %ymm4
    vpaddd	%ymm4, %ymm9, %ymm13
    vpshufb	%ymm14, %ymm12, %ymm4
    vpshufb	%ymm14, %ymm13, %ymm8
    vpxor	%ymm4, %ymm8, %ymm8
    vpaddd	288(%rsp), %ymm7, %ymm4
    vmovdqu	-128(%rsp), %ymm2
    vpaddd	%ymm2, %ymm4, %ymm12
    vmovdqu	128(%rsp), %ymm4
    vpshufb	%ymm14, %ymm4, %ymm4
    vpshufb	%ymm14, %ymm12, %ymm7
    vpxor	%ymm4, %ymm7, %ymm14
    vpaddd	%ymm0, %ymm5, %ymm0
    vmovdqu	%ymm0, -96(%rsp)
    vpxor	%ymm1, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm15
    vpaddd	%ymm6, %ymm11, %ymm0
    vmovdqu	%ymm0, 64(%rsp)
    vpxor	%ymm3, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm3
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm3, %ymm0, %ymm4
    vpaddd	(%rsp), %ymm8, %ymm0
    vmovdqu	%ymm0, 32(%rsp)
    vpxor	%ymm0, %ymm9, %ymm0
    vpsrld	$12, %ymm0, %ymm3
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm3, %ymm0, %ymm7
    vpaddd	-32(%rsp), %ymm14, %ymm0
    vmovdqu	%ymm0, -64(%rsp)
    vpxor	%ymm2, %ymm0, %ymm3
    vpsrld	$12, %ymm3, %ymm9
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm3, %ymm9, %ymm9
    vpaddd	160(%rsp), %ymm10, %ymm2
    vmovdqa	.LCPI16_8(%rip), %ymm0
    vpshufb	%ymm0, %ymm5, %ymm3
    vpaddd	%ymm2, %ymm15, %ymm10
    vpshufb	%ymm0, %ymm10, %ymm2
    vpxor	%ymm3, %ymm2, %ymm1
    vmovdqu	%ymm1, -128(%rsp)
    vmovdqu	96(%rsp), %ymm2
    vpaddd	224(%rsp), %ymm2, %ymm2
    vpaddd	%ymm4, %ymm2, %ymm11
    vpshufb	%ymm0, %ymm6, %ymm2
    vpshufb	%ymm0, %ymm11, %ymm3
    vpxor	%ymm2, %ymm3, %ymm6
    vpaddd	384(%rsp), %ymm13, %ymm2
    vpaddd	%ymm7, %ymm2, %ymm5
    vpshufb	%ymm0, %ymm8, %ymm2
    vpshufb	%ymm0, %ymm5, %ymm3
    vpxor	%ymm2, %ymm3, %ymm8
    vpaddd	192(%rsp), %ymm12, %ymm2
    vpaddd	%ymm2, %ymm9, %ymm12
    vpshufb	%ymm0, %ymm14, %ymm2
    vpshufb	%ymm0, %ymm12, %ymm3
    vpxor	%ymm2, %ymm3, %ymm14
    vpaddd	-96(%rsp), %ymm1, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm0, %ymm15, %ymm2
    vpsrld	$7, %ymm2, %ymm3
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm3, %ymm2, %ymm13
    vpaddd	64(%rsp), %ymm6, %ymm0
    vmovdqu	%ymm0, -32(%rsp)
    vpxor	%ymm4, %ymm0, %ymm1
    vpsrld	$7, %ymm1, %ymm2
    vpslld	$25, %ymm1, %ymm1
    vpor	%ymm2, %ymm1, %ymm15
    vpaddd	32(%rsp), %ymm8, %ymm3
    vpxor	%ymm7, %ymm3, %ymm1
    vpsrld	$7, %ymm1, %ymm2
    vpslld	$25, %ymm1, %ymm1
    vpor	%ymm2, %ymm1, %ymm0
    vmovdqu	%ymm0, -96(%rsp)
    vpaddd	-64(%rsp), %ymm14, %ymm2
    vpxor	%ymm2, %ymm9, %ymm0
    vpsrld	$7, %ymm0, %ymm1
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm0
    vpaddd	416(%rsp), %ymm10, %ymm1
    vmovdqa	.LCPI16_2(%rip), %ymm9
    vpshufb	%ymm9, %ymm6, %ymm4
    vpaddd	%ymm0, %ymm1, %ymm1
    vpshufb	%ymm9, %ymm1, %ymm6
    vpxor	%ymm4, %ymm6, %ymm4
    vpaddd	544(%rsp), %ymm11, %ymm6
    vpaddd	%ymm6, %ymm13, %ymm10
    vmovdqa	%ymm13, %ymm11
    vpshufb	%ymm9, %ymm8, %ymm6
    vpshufb	%ymm9, %ymm10, %ymm7
    vpxor	%ymm6, %ymm7, %ymm13
    vpaddd	480(%rsp), %ymm5, %ymm5
    vpaddd	%ymm5, %ymm15, %ymm8
    vpshufb	%ymm9, %ymm14, %ymm5
    vpshufb	%ymm9, %ymm8, %ymm6
    vpxor	%ymm5, %ymm6, %ymm6
    vpaddd	448(%rsp), %ymm12, %ymm5
    vmovdqu	-96(%rsp), %ymm14
    vpaddd	%ymm5, %ymm14, %ymm12
    vmovdqu	-128(%rsp), %ymm5
    vpshufb	%ymm9, %ymm5, %ymm5
    vpshufb	%ymm9, %ymm12, %ymm9
    vpxor	%ymm5, %ymm9, %ymm9
    vpaddd	%ymm3, %ymm4, %ymm3
    vmovdqu	%ymm3, -128(%rsp)
    vpxor	%ymm0, %ymm3, %ymm0
    vpsrld	$12, %ymm0, %ymm3
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm3, %ymm0, %ymm3
    vpaddd	%ymm2, %ymm13, %ymm0
    vmovdqu	%ymm0, 64(%rsp)
    vpxor	%ymm0, %ymm11, %ymm2
    vpsrld	$12, %ymm2, %ymm5
    vpslld	$20, %ymm2, %ymm2
    vpor	%ymm5, %ymm2, %ymm5
    vpaddd	(%rsp), %ymm6, %ymm0
    vmovdqu	%ymm0, 32(%rsp)
    vpxor	%ymm0, %ymm15, %ymm2
    vpsrld	$12, %ymm2, %ymm11
    vpslld	$20, %ymm2, %ymm2
    vpor	%ymm2, %ymm11, %ymm11
    vpaddd	-32(%rsp), %ymm9, %ymm15
    vpxor	%ymm14, %ymm15, %ymm2
    vpsrld	$12, %ymm2, %ymm14
    vpslld	$20, %ymm2, %ymm2
    vpor	%ymm2, %ymm14, %ymm7
    vpaddd	608(%rsp), %ymm1, %ymm1
    vmovdqa	.LCPI16_8(%rip), %ymm0
    vpshufb	%ymm0, %ymm4, %ymm4
    vpaddd	%ymm3, %ymm1, %ymm14
    vpshufb	%ymm0, %ymm14, %ymm1
    vpxor	%ymm4, %ymm1, %ymm4
    vpaddd	576(%rsp), %ymm10, %ymm1
    vpaddd	%ymm5, %ymm1, %ymm10
    vpshufb	%ymm0, %ymm13, %ymm1
    vpshufb	%ymm0, %ymm10, %ymm13
    vpxor	%ymm1, %ymm13, %ymm13
    vpaddd	640(%rsp), %ymm8, %ymm1
    vpaddd	%ymm1, %ymm11, %ymm8
    vpshufb	%ymm0, %ymm6, %ymm1
    vpshufb	%ymm0, %ymm8, %ymm6
    vpxor	%ymm1, %ymm6, %ymm2
    vmovdqu	%ymm2, -96(%rsp)
    vpaddd	384(%rsp), %ymm12, %ymm1
    vpaddd	%ymm7, %ymm1, %ymm6
    vmovdqu	%ymm6, -64(%rsp)
    vpshufb	%ymm0, %ymm9, %ymm1
    vpshufb	%ymm0, %ymm6, %ymm6
    vpxor	%ymm1, %ymm6, %ymm6
    vpaddd	-128(%rsp), %ymm4, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm3, %ymm0, %ymm1
    vpsrld	$7, %ymm1, %ymm3
    vpslld	$25, %ymm1, %ymm1
    vpor	%ymm3, %ymm1, %ymm0
    vmovdqu	%ymm0, 96(%rsp)
    vpaddd	64(%rsp), %ymm13, %ymm0
    vmovdqu	%ymm0, -32(%rsp)
    vmovdqa	%ymm13, %ymm9
    vpxor	%ymm5, %ymm0, %ymm0
    vpsrld	$7, %ymm0, %ymm1
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm1
    vpaddd	32(%rsp), %ymm2, %ymm0
    vpxor	%ymm0, %ymm11, %ymm3
    vpsrld	$7, %ymm3, %ymm5
    vpslld	$25, %ymm3, %ymm3
    vpor	%ymm5, %ymm3, %ymm12
    vpaddd	%ymm6, %ymm15, %ymm11
    vpxor	%ymm7, %ymm11, %ymm2
    vpsrld	$7, %ymm2, %ymm3
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm3, %ymm2, %ymm15
    vpaddd	512(%rsp), %ymm14, %ymm2
    vmovdqa	.LCPI16_2(%rip), %ymm14
    vpshufb	%ymm14, %ymm6, %ymm3
    vpaddd	%ymm1, %ymm2, %ymm2
    vpshufb	%ymm14, %ymm2, %ymm5
    vpxor	%ymm3, %ymm5, %ymm5
    vpaddd	320(%rsp), %ymm10, %ymm3
    vpaddd	%ymm3, %ymm12, %ymm13
    vpshufb	%ymm14, %ymm4, %ymm3
    vpshufb	%ymm14, %ymm13, %ymm4
    vpxor	%ymm3, %ymm4, %ymm6
    vpaddd	160(%rsp), %ymm8, %ymm3
    vpaddd	%ymm3, %ymm15, %ymm8
    vpshufb	%ymm14, %ymm9, %ymm3
    vpshufb	%ymm14, %ymm8, %ymm4
    vpxor	%ymm3, %ymm4, %ymm3
    vmovdqu	-64(%rsp), %ymm4
    vpaddd	192(%rsp), %ymm4, %ymm4
    vmovdqu	96(%rsp), %ymm7
    vpaddd	%ymm7, %ymm4, %ymm9
    vmovdqu	%ymm9, -128(%rsp)
    vmovdqu	-96(%rsp), %ymm4
    vpshufb	%ymm14, %ymm4, %ymm4
    vpshufb	%ymm14, %ymm9, %ymm10
    vpxor	%ymm4, %ymm10, %ymm14
    vpaddd	%ymm0, %ymm5, %ymm0
    vmovdqu	%ymm0, -96(%rsp)
    vpxor	%ymm1, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm10
    vpaddd	%ymm6, %ymm11, %ymm11
    vpxor	%ymm12, %ymm11, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm4
    vpaddd	(%rsp), %ymm3, %ymm0
    vmovdqu	%ymm0, 64(%rsp)
    vpxor	%ymm0, %ymm15, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm15
    vpaddd	-32(%rsp), %ymm14, %ymm0
    vmovdqu	%ymm0, 32(%rsp)
    vpxor	%ymm7, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm9
    vpaddd	224(%rsp), %ymm2, %ymm2
    vmovdqa	.LCPI16_8(%rip), %ymm0
    vpshufb	%ymm0, %ymm5, %ymm1
    vpaddd	%ymm2, %ymm10, %ymm7
    vpshufb	%ymm0, %ymm7, %ymm2
    vpxor	%ymm1, %ymm2, %ymm2
    vmovdqu	%ymm2, -64(%rsp)
    vpaddd	352(%rsp), %ymm13, %ymm1
    vpaddd	%ymm4, %ymm1, %ymm12
    vpshufb	%ymm0, %ymm6, %ymm1
    vpshufb	%ymm0, %ymm12, %ymm5
    vpxor	%ymm1, %ymm5, %ymm1
    vpaddd	288(%rsp), %ymm8, %ymm5
    vpaddd	%ymm5, %ymm15, %ymm8
    vpshufb	%ymm0, %ymm3, %ymm3
    vpshufb	%ymm0, %ymm8, %ymm5
    vpxor	%ymm3, %ymm5, %ymm3
    vmovdqu	-128(%rsp), %ymm5
    vpaddd	256(%rsp), %ymm5, %ymm5
    vpaddd	%ymm5, %ymm9, %ymm6
    vmovdqu	%ymm6, -128(%rsp)
    vpshufb	%ymm0, %ymm14, %ymm5
    vpshufb	%ymm0, %ymm6, %ymm6
    vpxor	%ymm5, %ymm6, %ymm14
    vpaddd	-96(%rsp), %ymm2, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm0, %ymm10, %ymm5
    vpsrld	$7, %ymm5, %ymm6
    vpslld	$25, %ymm5, %ymm5
    vpor	%ymm6, %ymm5, %ymm2
    vpaddd	%ymm1, %ymm11, %ymm0
    vmovdqu	%ymm0, -32(%rsp)
    vpxor	%ymm4, %ymm0, %ymm4
    vpsrld	$7, %ymm4, %ymm5
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm5, %ymm4, %ymm0
    vmovdqu	%ymm0, 128(%rsp)
    vpaddd	64(%rsp), %ymm3, %ymm11
    vpxor	%ymm15, %ymm11, %ymm4
    vpsrld	$7, %ymm4, %ymm6
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm6, %ymm4, %ymm0
    vmovdqu	%ymm0, 96(%rsp)
    vpaddd	32(%rsp), %ymm14, %ymm13
    vpxor	%ymm9, %ymm13, %ymm4
    vpsrld	$7, %ymm4, %ymm6
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm6, %ymm4, %ymm15
    vpaddd	544(%rsp), %ymm7, %ymm0
    vmovdqa	.LCPI16_2(%rip), %ymm9
    vpshufb	%ymm9, %ymm1, %ymm1
    vpaddd	%ymm0, %ymm15, %ymm6
    vpshufb	%ymm9, %ymm6, %ymm4
    vpxor	%ymm1, %ymm4, %ymm4
    vpaddd	576(%rsp), %ymm12, %ymm1
    vpaddd	%ymm2, %ymm1, %ymm10
    vmovdqa	%ymm2, %ymm5
    vpshufb	%ymm9, %ymm3, %ymm1
    vpshufb	%ymm9, %ymm10, %ymm2
    vpxor	%ymm1, %ymm2, %ymm12
    vpaddd	384(%rsp), %ymm8, %ymm1
    vmovdqu	128(%rsp), %ymm0
    vpaddd	%ymm0, %ymm1, %ymm2
    vmovdqu	%ymm2, -96(%rsp)
    vpshufb	%ymm9, %ymm14, %ymm1
    vpshufb	%ymm9, %ymm2, %ymm2
    vpxor	%ymm1, %ymm2, %ymm8
    vmovdqu	-128(%rsp), %ymm1
    vpaddd	480(%rsp), %ymm1, %ymm1
    vmovdqu	96(%rsp), %ymm14
    vpaddd	%ymm1, %ymm14, %ymm2
    vmovdqu	%ymm2, -128(%rsp)
    vmovdqu	-64(%rsp), %ymm1
    vpshufb	%ymm9, %ymm1, %ymm1
    vpshufb	%ymm9, %ymm2, %ymm2
    vpxor	%ymm1, %ymm2, %ymm9
    vpaddd	%ymm4, %ymm11, %ymm11
    vpxor	%ymm15, %ymm11, %ymm1
    vpsrld	$12, %ymm1, %ymm2
    vpslld	$20, %ymm1, %ymm1
    vpor	%ymm2, %ymm1, %ymm7
    vpaddd	%ymm13, %ymm12, %ymm1
    vmovdqu	%ymm1, 64(%rsp)
    vpxor	%ymm5, %ymm1, %ymm3
    vpsrld	$12, %ymm3, %ymm13
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm3, %ymm13, %ymm13
    vpaddd	(%rsp), %ymm8, %ymm1
    vmovdqu	%ymm1, 32(%rsp)
    vpxor	%ymm0, %ymm1, %ymm3
    vpsrld	$12, %ymm3, %ymm5
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm5, %ymm3, %ymm5
    vpaddd	-32(%rsp), %ymm9, %ymm15
    vpxor	%ymm14, %ymm15, %ymm3
    vpsrld	$12, %ymm3, %ymm14
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm3, %ymm14, %ymm3
    vpaddd	448(%rsp), %ymm6, %ymm0
    vmovdqa	.LCPI16_8(%rip), %ymm1
    vpshufb	%ymm1, %ymm4, %ymm4
    vpaddd	%ymm7, %ymm0, %ymm14
    vpshufb	%ymm1, %ymm14, %ymm0
    vpxor	%ymm4, %ymm0, %ymm2
    vmovdqu	%ymm2, -64(%rsp)
    vpaddd	320(%rsp), %ymm10, %ymm0
    vpaddd	%ymm0, %ymm13, %ymm10
    vpshufb	%ymm1, %ymm12, %ymm0
    vpshufb	%ymm1, %ymm10, %ymm4
    vpxor	%ymm0, %ymm4, %ymm12
    vmovdqu	-96(%rsp), %ymm0
    vpaddd	416(%rsp), %ymm0, %ymm0
    vpaddd	%ymm5, %ymm0, %ymm4
    vmovdqu	%ymm4, -32(%rsp)
    vpshufb	%ymm1, %ymm8, %ymm0
    vpshufb	%ymm1, %ymm4, %ymm4
    vpxor	%ymm0, %ymm4, %ymm8
    vmovdqu	%ymm8, 96(%rsp)
    vmovdqu	-128(%rsp), %ymm0
    vpaddd	288(%rsp), %ymm0, %ymm0
    vpaddd	%ymm3, %ymm0, %ymm4
    vpshufb	%ymm1, %ymm9, %ymm0
    vpshufb	%ymm1, %ymm4, %ymm6
    vpxor	%ymm0, %ymm6, %ymm6
    vpaddd	%ymm2, %ymm11, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm7, %ymm0, %ymm0
    vpsrld	$7, %ymm0, %ymm2
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm2, %ymm0, %ymm0
    vmovdqu	%ymm0, -96(%rsp)
    vpaddd	64(%rsp), %ymm12, %ymm9
    vmovdqa	%ymm12, %ymm7
    vpxor	%ymm13, %ymm9, %ymm0
    vpsrld	$7, %ymm0, %ymm1
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm1
    vpaddd	32(%rsp), %ymm8, %ymm0
    vpxor	%ymm5, %ymm0, %ymm2
    vpsrld	$7, %ymm2, %ymm5
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm5, %ymm2, %ymm13
    vpaddd	%ymm6, %ymm15, %ymm11
    vpxor	%ymm3, %ymm11, %ymm2
    vpsrld	$7, %ymm2, %ymm3
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm3, %ymm2, %ymm15
    vpaddd	608(%rsp), %ymm14, %ymm2
    vmovdqa	.LCPI16_2(%rip), %ymm14
    vpshufb	%ymm14, %ymm6, %ymm3
    vpaddd	%ymm1, %ymm2, %ymm8
    vpshufb	%ymm14, %ymm8, %ymm5
    vpxor	%ymm3, %ymm5, %ymm5
    vpaddd	160(%rsp), %ymm10, %ymm3
    vpaddd	%ymm3, %ymm13, %ymm12
    vmovdqu	-64(%rsp), %ymm2
    vpshufb	%ymm14, %ymm2, %ymm3
    vpshufb	%ymm14, %ymm12, %ymm6
    vpxor	%ymm3, %ymm6, %ymm6
    vmovdqu	-32(%rsp), %ymm2
    vpaddd	224(%rsp), %ymm2, %ymm3
    vpaddd	%ymm3, %ymm15, %ymm2
    vmovdqu	%ymm2, -64(%rsp)
    vpshufb	%ymm14, %ymm7, %ymm3
    vpshufb	%ymm14, %ymm2, %ymm10
    vpxor	%ymm3, %ymm10, %ymm3
    vpaddd	256(%rsp), %ymm4, %ymm7
    vmovdqu	-96(%rsp), %ymm2
    vpaddd	%ymm2, %ymm7, %ymm7
    vmovdqu	%ymm7, -32(%rsp)
    vmovdqu	96(%rsp), %ymm4
    vpshufb	%ymm14, %ymm4, %ymm4
    vpshufb	%ymm14, %ymm7, %ymm10
    vpxor	%ymm4, %ymm10, %ymm14
    vpaddd	%ymm0, %ymm5, %ymm0
    vmovdqu	%ymm0, -128(%rsp)
    vpxor	%ymm1, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm10
    vpaddd	%ymm6, %ymm11, %ymm11
    vpxor	%ymm13, %ymm11, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm4
    vpaddd	(%rsp), %ymm3, %ymm0
    vmovdqu	%ymm0, 64(%rsp)
    vpxor	%ymm0, %ymm15, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm15
    vpaddd	%ymm9, %ymm14, %ymm13
    vpxor	%ymm2, %ymm13, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm9
    vpaddd	352(%rsp), %ymm8, %ymm2
    vmovdqa	.LCPI16_8(%rip), %ymm0
    vpshufb	%ymm0, %ymm5, %ymm1
    vpaddd	%ymm2, %ymm10, %ymm7
    vpshufb	%ymm0, %ymm7, %ymm2
    vpxor	%ymm1, %ymm2, %ymm2
    vmovdqu	%ymm2, 32(%rsp)
    vpaddd	640(%rsp), %ymm12, %ymm1
    vpaddd	%ymm4, %ymm1, %ymm12
    vpshufb	%ymm0, %ymm6, %ymm1
    vpshufb	%ymm0, %ymm12, %ymm5
    vpxor	%ymm1, %ymm5, %ymm8
    vmovdqu	-64(%rsp), %ymm1
    vpaddd	192(%rsp), %ymm1, %ymm5
    vpaddd	%ymm5, %ymm15, %ymm1
    vmovdqu	%ymm1, -96(%rsp)
    vpshufb	%ymm0, %ymm3, %ymm3
    vpshufb	%ymm0, %ymm1, %ymm5
    vpxor	%ymm3, %ymm5, %ymm3
    vmovdqu	-32(%rsp), %ymm1
    vpaddd	512(%rsp), %ymm1, %ymm5
    vpaddd	%ymm5, %ymm9, %ymm1
    vmovdqu	%ymm1, -64(%rsp)
    vpshufb	%ymm0, %ymm14, %ymm5
    vpshufb	%ymm0, %ymm1, %ymm6
    vpxor	%ymm5, %ymm6, %ymm14
    vpaddd	-128(%rsp), %ymm2, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm0, %ymm10, %ymm5
    vpsrld	$7, %ymm5, %ymm6
    vpslld	$25, %ymm5, %ymm5
    vpor	%ymm6, %ymm5, %ymm2
    vpaddd	%ymm11, %ymm8, %ymm0
    vmovdqu	%ymm0, -32(%rsp)
    vpxor	%ymm4, %ymm0, %ymm4
    vpsrld	$7, %ymm4, %ymm5
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm5, %ymm4, %ymm0
    vmovdqu	%ymm0, 128(%rsp)
    vpaddd	64(%rsp), %ymm3, %ymm11
    vpxor	%ymm15, %ymm11, %ymm4
    vpsrld	$7, %ymm4, %ymm6
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm6, %ymm4, %ymm0
    vmovdqu	%ymm0, 96(%rsp)
    vpaddd	%ymm13, %ymm14, %ymm13
    vpxor	%ymm9, %ymm13, %ymm4
    vpsrld	$7, %ymm4, %ymm6
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm6, %ymm4, %ymm15
    vpaddd	576(%rsp), %ymm7, %ymm0
    vmovdqa	.LCPI16_2(%rip), %ymm9
    vpshufb	%ymm9, %ymm8, %ymm1
    vpaddd	%ymm0, %ymm15, %ymm6
    vpshufb	%ymm9, %ymm6, %ymm4
    vpxor	%ymm1, %ymm4, %ymm4
    vpaddd	320(%rsp), %ymm12, %ymm1
    vpaddd	%ymm2, %ymm1, %ymm10
    vmovdqa	%ymm2, %ymm5
    vpshufb	%ymm9, %ymm3, %ymm1
    vpshufb	%ymm9, %ymm10, %ymm2
    vpxor	%ymm1, %ymm2, %ymm12
    vmovdqu	-96(%rsp), %ymm0
    vpaddd	288(%rsp), %ymm0, %ymm1
    vmovdqu	128(%rsp), %ymm0
    vpaddd	%ymm0, %ymm1, %ymm2
    vmovdqu	%ymm2, -128(%rsp)
    vpshufb	%ymm9, %ymm14, %ymm1
    vpshufb	%ymm9, %ymm2, %ymm2
    vpxor	%ymm1, %ymm2, %ymm8
    vmovdqu	-64(%rsp), %ymm1
    vpaddd	384(%rsp), %ymm1, %ymm1
    vmovdqu	96(%rsp), %ymm14
    vpaddd	%ymm1, %ymm14, %ymm2
    vmovdqu	%ymm2, -64(%rsp)
    vmovdqu	32(%rsp), %ymm1
    vpshufb	%ymm9, %ymm1, %ymm1
    vpshufb	%ymm9, %ymm2, %ymm2
    vpxor	%ymm1, %ymm2, %ymm9
    vpaddd	%ymm4, %ymm11, %ymm11
    vpxor	%ymm15, %ymm11, %ymm1
    vpsrld	$12, %ymm1, %ymm2
    vpslld	$20, %ymm1, %ymm1
    vpor	%ymm2, %ymm1, %ymm7
    vpaddd	%ymm13, %ymm12, %ymm1
    vmovdqu	%ymm1, 64(%rsp)
    vpxor	%ymm5, %ymm1, %ymm3
    vpsrld	$12, %ymm3, %ymm13
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm3, %ymm13, %ymm13
    vpaddd	(%rsp), %ymm8, %ymm1
    vmovdqu	%ymm1, 32(%rsp)
    vpxor	%ymm0, %ymm1, %ymm3
    vpsrld	$12, %ymm3, %ymm5
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm5, %ymm3, %ymm5
    vpaddd	-32(%rsp), %ymm9, %ymm15
    vpxor	%ymm14, %ymm15, %ymm3
    vpsrld	$12, %ymm3, %ymm14
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm3, %ymm14, %ymm3
    vpaddd	480(%rsp), %ymm6, %ymm0
    vmovdqa	.LCPI16_8(%rip), %ymm1
    vpshufb	%ymm1, %ymm4, %ymm4
    vpaddd	%ymm7, %ymm0, %ymm14
    vpshufb	%ymm1, %ymm14, %ymm0
    vpxor	%ymm4, %ymm0, %ymm2
    vmovdqu	%ymm2, -96(%rsp)
    vpaddd	160(%rsp), %ymm10, %ymm0
    vpaddd	%ymm0, %ymm13, %ymm10
    vpshufb	%ymm1, %ymm12, %ymm0
    vpshufb	%ymm1, %ymm10, %ymm4
    vpxor	%ymm0, %ymm4, %ymm12
    vmovdqu	-128(%rsp), %ymm0
    vpaddd	544(%rsp), %ymm0, %ymm0
    vpaddd	%ymm5, %ymm0, %ymm4
    vmovdqu	%ymm4, -32(%rsp)
    vpshufb	%ymm1, %ymm8, %ymm0
    vpshufb	%ymm1, %ymm4, %ymm4
    vpxor	%ymm0, %ymm4, %ymm8
    vmovdqu	%ymm8, -128(%rsp)
    vmovdqu	-64(%rsp), %ymm0
    vpaddd	192(%rsp), %ymm0, %ymm0
    vpaddd	%ymm3, %ymm0, %ymm4
    vpshufb	%ymm1, %ymm9, %ymm0
    vpshufb	%ymm1, %ymm4, %ymm6
    vpxor	%ymm0, %ymm6, %ymm6
    vpaddd	%ymm2, %ymm11, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm7, %ymm0, %ymm0
    vpsrld	$7, %ymm0, %ymm2
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm2, %ymm0, %ymm0
    vmovdqu	%ymm0, 96(%rsp)
    vpaddd	64(%rsp), %ymm12, %ymm9
    vmovdqa	%ymm12, %ymm7
    vpxor	%ymm13, %ymm9, %ymm0
    vpsrld	$7, %ymm0, %ymm1
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm1
    vpaddd	32(%rsp), %ymm8, %ymm0
    vpxor	%ymm5, %ymm0, %ymm2
    vpsrld	$7, %ymm2, %ymm5
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm5, %ymm2, %ymm13
    vpaddd	%ymm6, %ymm15, %ymm11
    vpxor	%ymm3, %ymm11, %ymm2
    vpsrld	$7, %ymm2, %ymm3
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm3, %ymm2, %ymm15
    vpaddd	448(%rsp), %ymm14, %ymm2
    vmovdqa	.LCPI16_2(%rip), %ymm14
    vpshufb	%ymm14, %ymm6, %ymm3
    vpaddd	%ymm1, %ymm2, %ymm8
    vpshufb	%ymm14, %ymm8, %ymm5
    vpxor	%ymm3, %ymm5, %ymm5
    vpaddd	224(%rsp), %ymm10, %ymm3
    vpaddd	%ymm3, %ymm13, %ymm12
    vmovdqu	-96(%rsp), %ymm2
    vpshufb	%ymm14, %ymm2, %ymm3
    vpshufb	%ymm14, %ymm12, %ymm6
    vpxor	%ymm3, %ymm6, %ymm6
    vmovdqu	-32(%rsp), %ymm2
    vpaddd	352(%rsp), %ymm2, %ymm3
    vpaddd	%ymm3, %ymm15, %ymm2
    vmovdqu	%ymm2, -64(%rsp)
    vpshufb	%ymm14, %ymm7, %ymm3
    vpshufb	%ymm14, %ymm2, %ymm10
    vpxor	%ymm3, %ymm10, %ymm3
    vpaddd	512(%rsp), %ymm4, %ymm7
    vmovdqu	96(%rsp), %ymm2
    vpaddd	%ymm2, %ymm7, %ymm7
    vmovdqu	%ymm7, -32(%rsp)
    vmovdqu	-128(%rsp), %ymm4
    vpshufb	%ymm14, %ymm4, %ymm4
    vpshufb	%ymm14, %ymm7, %ymm10
    vpxor	%ymm4, %ymm10, %ymm14
    vpaddd	%ymm0, %ymm5, %ymm0
    vmovdqu	%ymm0, -128(%rsp)
    vpxor	%ymm1, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm10
    vpaddd	%ymm6, %ymm11, %ymm11
    vpxor	%ymm13, %ymm11, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm4
    vpaddd	(%rsp), %ymm3, %ymm0
    vmovdqu	%ymm0, 64(%rsp)
    vpxor	%ymm0, %ymm15, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm15
    vpaddd	%ymm9, %ymm14, %ymm13
    vpxor	%ymm2, %ymm13, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm9
    vpaddd	640(%rsp), %ymm8, %ymm2
    vmovdqa	.LCPI16_8(%rip), %ymm0
    vpshufb	%ymm0, %ymm5, %ymm1
    vpaddd	%ymm2, %ymm10, %ymm7
    vpshufb	%ymm0, %ymm7, %ymm2
    vpxor	%ymm1, %ymm2, %ymm2
    vmovdqu	%ymm2, 32(%rsp)
    vpaddd	416(%rsp), %ymm12, %ymm1
    vpaddd	%ymm4, %ymm1, %ymm12
    vpshufb	%ymm0, %ymm6, %ymm1
    vpshufb	%ymm0, %ymm12, %ymm5
    vpxor	%ymm1, %ymm5, %ymm8
    vmovdqu	-64(%rsp), %ymm1
    vpaddd	256(%rsp), %ymm1, %ymm5
    vpaddd	%ymm5, %ymm15, %ymm1
    vmovdqu	%ymm1, -96(%rsp)
    vpshufb	%ymm0, %ymm3, %ymm3
    vpshufb	%ymm0, %ymm1, %ymm5
    vpxor	%ymm3, %ymm5, %ymm3
    vmovdqu	-32(%rsp), %ymm1
    vpaddd	608(%rsp), %ymm1, %ymm5
    vpaddd	%ymm5, %ymm9, %ymm1
    vmovdqu	%ymm1, -64(%rsp)
    vpshufb	%ymm0, %ymm14, %ymm5
    vpshufb	%ymm0, %ymm1, %ymm6
    vpxor	%ymm5, %ymm6, %ymm14
    vpaddd	-128(%rsp), %ymm2, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm0, %ymm10, %ymm5
    vpsrld	$7, %ymm5, %ymm6
    vpslld	$25, %ymm5, %ymm5
    vpor	%ymm6, %ymm5, %ymm2
    vpaddd	%ymm11, %ymm8, %ymm0
    vmovdqu	%ymm0, -32(%rsp)
    vpxor	%ymm4, %ymm0, %ymm4
    vpsrld	$7, %ymm4, %ymm5
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm5, %ymm4, %ymm10
    vpaddd	64(%rsp), %ymm3, %ymm11
    vpxor	%ymm15, %ymm11, %ymm4
    vpsrld	$7, %ymm4, %ymm6
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm6, %ymm4, %ymm0
    vmovdqu	%ymm0, 96(%rsp)
    vpaddd	%ymm13, %ymm14, %ymm13
    vpxor	%ymm9, %ymm13, %ymm4
    vpsrld	$7, %ymm4, %ymm6
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm6, %ymm4, %ymm15
    vpaddd	320(%rsp), %ymm7, %ymm0
    vmovdqa	.LCPI16_2(%rip), %ymm9
    vpshufb	%ymm9, %ymm8, %ymm1
    vpaddd	%ymm0, %ymm15, %ymm0
    vpshufb	%ymm9, %ymm0, %ymm4
    vpxor	%ymm1, %ymm4, %ymm4
    vpaddd	160(%rsp), %ymm12, %ymm1
    vpaddd	%ymm2, %ymm1, %ymm7
    vmovdqa	%ymm2, %ymm5
    vpshufb	%ymm9, %ymm3, %ymm1
    vpshufb	%ymm9, %ymm7, %ymm2
    vpxor	%ymm1, %ymm2, %ymm12
    vmovdqu	-96(%rsp), %ymm1
    vpaddd	192(%rsp), %ymm1, %ymm1
    vpaddd	%ymm1, %ymm10, %ymm2
    vmovdqu	%ymm2, -128(%rsp)
    vpshufb	%ymm9, %ymm14, %ymm1
    vpshufb	%ymm9, %ymm2, %ymm2
    vpxor	%ymm1, %ymm2, %ymm6
    vmovdqu	-64(%rsp), %ymm1
    vpaddd	288(%rsp), %ymm1, %ymm1
    vmovdqu	96(%rsp), %ymm14
    vpaddd	%ymm1, %ymm14, %ymm2
    vmovdqu	%ymm2, -64(%rsp)
    vmovdqu	32(%rsp), %ymm1
    vpshufb	%ymm9, %ymm1, %ymm1
    vpshufb	%ymm9, %ymm2, %ymm2
    vpxor	%ymm1, %ymm2, %ymm9
    vmovdqu	%ymm9, -96(%rsp)
    vpaddd	%ymm4, %ymm11, %ymm11
    vpxor	%ymm15, %ymm11, %ymm1
    vpsrld	$12, %ymm1, %ymm2
    vpslld	$20, %ymm1, %ymm1
    vpor	%ymm2, %ymm1, %ymm8
    vpaddd	%ymm13, %ymm12, %ymm1
    vmovdqu	%ymm1, 64(%rsp)
    vpxor	%ymm5, %ymm1, %ymm3
    vpsrld	$12, %ymm3, %ymm13
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm3, %ymm13, %ymm13
    vpaddd	(%rsp), %ymm6, %ymm1
    vmovdqu	%ymm1, 32(%rsp)
    vpxor	%ymm1, %ymm10, %ymm3
    vpsrld	$12, %ymm3, %ymm5
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm5, %ymm3, %ymm5
    vpaddd	-32(%rsp), %ymm9, %ymm15
    vpxor	%ymm14, %ymm15, %ymm3
    vpsrld	$12, %ymm3, %ymm14
    vpslld	$20, %ymm3, %ymm3
    vpor	%ymm3, %ymm14, %ymm9
    vpaddd	384(%rsp), %ymm0, %ymm0
    vmovdqa	.LCPI16_8(%rip), %ymm1
    vpshufb	%ymm1, %ymm4, %ymm4
    vpaddd	%ymm0, %ymm8, %ymm14
    vpshufb	%ymm1, %ymm14, %ymm0
    vpxor	%ymm4, %ymm0, %ymm2
    vmovdqu	%ymm2, 96(%rsp)
    vpaddd	224(%rsp), %ymm7, %ymm0
    vpaddd	%ymm0, %ymm13, %ymm10
    vpshufb	%ymm1, %ymm12, %ymm0
    vpshufb	%ymm1, %ymm10, %ymm4
    vpxor	%ymm0, %ymm4, %ymm7
    vmovdqu	-128(%rsp), %ymm0
    vpaddd	576(%rsp), %ymm0, %ymm0
    vpaddd	%ymm5, %ymm0, %ymm3
    vmovdqu	%ymm3, -128(%rsp)
    vpshufb	%ymm1, %ymm6, %ymm0
    vpshufb	%ymm1, %ymm3, %ymm4
    vpxor	%ymm0, %ymm4, %ymm3
    vmovdqu	%ymm3, 128(%rsp)
    vmovdqu	-64(%rsp), %ymm0
    vpaddd	256(%rsp), %ymm0, %ymm0
    vpaddd	%ymm0, %ymm9, %ymm4
    vmovdqu	-96(%rsp), %ymm0
    vpshufb	%ymm1, %ymm0, %ymm0
    vpshufb	%ymm1, %ymm4, %ymm6
    vpxor	%ymm0, %ymm6, %ymm6
    vpaddd	%ymm2, %ymm11, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm0, %ymm8, %ymm0
    vpsrld	$7, %ymm0, %ymm2
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm2, %ymm0, %ymm12
    vpaddd	64(%rsp), %ymm7, %ymm0
    vmovdqu	%ymm0, -32(%rsp)
    vpxor	%ymm0, %ymm13, %ymm0
    vpsrld	$7, %ymm0, %ymm1
    vpslld	$25, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm1
    vpaddd	32(%rsp), %ymm3, %ymm0
    vpxor	%ymm5, %ymm0, %ymm2
    vpsrld	$7, %ymm2, %ymm5
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm5, %ymm2, %ymm11
    vpaddd	%ymm6, %ymm15, %ymm13
    vpxor	%ymm9, %ymm13, %ymm2
    vpsrld	$7, %ymm2, %ymm3
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm3, %ymm2, %ymm15
    vpaddd	480(%rsp), %ymm14, %ymm2
    vmovdqa	.LCPI16_2(%rip), %ymm14
    vpshufb	%ymm14, %ymm6, %ymm3
    vpaddd	%ymm1, %ymm2, %ymm2
    vpshufb	%ymm14, %ymm2, %ymm5
    vpxor	%ymm3, %ymm5, %ymm5
    vpaddd	352(%rsp), %ymm10, %ymm3
    vpaddd	%ymm3, %ymm11, %ymm6
    vmovdqu	%ymm6, -96(%rsp)
    vmovdqu	96(%rsp), %ymm3
    vpshufb	%ymm14, %ymm3, %ymm3
    vpshufb	%ymm14, %ymm6, %ymm6
    vpxor	%ymm3, %ymm6, %ymm6
    vmovdqu	-128(%rsp), %ymm3
    vpaddd	640(%rsp), %ymm3, %ymm3
    vpaddd	%ymm3, %ymm15, %ymm8
    vpshufb	%ymm14, %ymm7, %ymm3
    vpshufb	%ymm14, %ymm8, %ymm10
    vpxor	%ymm3, %ymm10, %ymm9
    vmovdqu	%ymm9, 672(%rsp)
    vpaddd	608(%rsp), %ymm4, %ymm7
    vpaddd	%ymm7, %ymm12, %ymm7
    vmovdqa	%ymm12, %ymm3
    vmovdqu	128(%rsp), %ymm4
    vpshufb	%ymm14, %ymm4, %ymm4
    vpshufb	%ymm14, %ymm7, %ymm10
    vpxor	%ymm4, %ymm10, %ymm14
    vpaddd	%ymm0, %ymm5, %ymm0
    vmovdqu	%ymm0, -128(%rsp)
    vpxor	%ymm1, %ymm0, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm10
    vpaddd	%ymm6, %ymm13, %ymm0
    vmovdqu	%ymm0, 32(%rsp)
    vpxor	%ymm0, %ymm11, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm13
    vpaddd	(%rsp), %ymm9, %ymm0
    vmovdqu	%ymm0, 64(%rsp)
    vpxor	%ymm0, %ymm15, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm12
    vmovdqu	%ymm12, 96(%rsp)
    vpaddd	-32(%rsp), %ymm14, %ymm15
    vpxor	%ymm3, %ymm15, %ymm0
    vpsrld	$12, %ymm0, %ymm1
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm1, %ymm0, %ymm9
    vpaddd	416(%rsp), %ymm2, %ymm2
    vmovdqa	.LCPI16_8(%rip), %ymm0
    vpshufb	%ymm0, %ymm5, %ymm1
    vpaddd	%ymm2, %ymm10, %ymm11
    vpshufb	%ymm0, %ymm11, %ymm2
    vpxor	%ymm1, %ymm2, %ymm4
    vmovdqu	%ymm4, -64(%rsp)
    vmovdqu	-96(%rsp), %ymm1
    vpaddd	544(%rsp), %ymm1, %ymm1
    vpaddd	%ymm1, %ymm13, %ymm1
    vpshufb	%ymm0, %ymm6, %ymm2
    vpshufb	%ymm0, %ymm1, %ymm5
    vpxor	%ymm2, %ymm5, %ymm2
    vpaddd	512(%rsp), %ymm8, %ymm5
    vpaddd	%ymm5, %ymm12, %ymm8
    vmovdqu	672(%rsp), %ymm3
    vpshufb	%ymm0, %ymm3, %ymm3
    vpshufb	%ymm0, %ymm8, %ymm5
    vpxor	%ymm3, %ymm5, %ymm12
    vpaddd	448(%rsp), %ymm7, %ymm3
    vpaddd	%ymm3, %ymm9, %ymm3
    vpshufb	%ymm0, %ymm14, %ymm6
    vpshufb	%ymm0, %ymm3, %ymm7
    vpxor	%ymm6, %ymm7, %ymm14
    vpaddd	-128(%rsp), %ymm4, %ymm0
    vmovdqu	%ymm0, -32(%rsp)
    vpxor	%ymm0, %ymm10, %ymm6
    vpsrld	$7, %ymm6, %ymm10
    vpslld	$25, %ymm6, %ymm6
    vpor	%ymm6, %ymm10, %ymm10
    vpaddd	32(%rsp), %ymm2, %ymm0
    vmovdqu	%ymm0, (%rsp)
    vpxor	%ymm0, %ymm13, %ymm4
    vpsrld	$7, %ymm4, %ymm6
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm6, %ymm4, %ymm0
    vmovdqu	%ymm0, -128(%rsp)
    vpaddd	%ymm15, %ymm14, %ymm6
    vpxor	%ymm6, %ymm9, %ymm4
    vpsrld	$7, %ymm4, %ymm9
    vpslld	$25, %ymm4, %ymm4
    vpor	%ymm4, %ymm9, %ymm9
    vpaddd	160(%rsp), %ymm11, %ymm0
    vpaddd	224(%rsp), %ymm1, %ymm4
    vpaddd	256(%rsp), %ymm8, %ymm8
    vpaddd	64(%rsp), %ymm12, %ymm1
    vpxor	96(%rsp), %ymm1, %ymm7
    vpsrld	$7, %ymm7, %ymm11
    vpslld	$25, %ymm7, %ymm7
    vpor	%ymm7, %ymm11, %ymm11
    vpaddd	192(%rsp), %ymm3, %ymm7
    vpaddd	%ymm0, %ymm9, %ymm15
    vmovdqa	.LCPI16_2(%rip), %ymm0
    vpshufb	%ymm0, %ymm2, %ymm3
    vpshufb	%ymm0, %ymm15, %ymm2
    vpxor	%ymm3, %ymm2, %ymm13
    vpaddd	%ymm4, %ymm10, %ymm3
    vpshufb	%ymm0, %ymm12, %ymm2
    vpshufb	%ymm0, %ymm3, %ymm4
    vpxor	%ymm2, %ymm4, %ymm12
    vmovdqu	%ymm12, 64(%rsp)
    vmovdqu	-128(%rsp), %ymm4
    vpaddd	%ymm4, %ymm8, %ymm2
    vpshufb	%ymm0, %ymm14, %ymm5
    vpshufb	%ymm0, %ymm2, %ymm8
    vpxor	%ymm5, %ymm8, %ymm5
    vmovdqu	%ymm5, 32(%rsp)
    vpaddd	%ymm7, %ymm11, %ymm8
    vmovdqu	-64(%rsp), %ymm7
    vpshufb	%ymm0, %ymm7, %ymm7
    vpshufb	%ymm0, %ymm8, %ymm14
    vpxor	%ymm7, %ymm14, %ymm7
    vpaddd	%ymm1, %ymm13, %ymm0
    vmovdqu	%ymm0, 192(%rsp)
    vpxor	%ymm0, %ymm9, %ymm1
    vpsrld	$12, %ymm1, %ymm9
    vpslld	$20, %ymm1, %ymm1
    vpor	%ymm1, %ymm9, %ymm14
    vpaddd	%ymm6, %ymm12, %ymm0
    vmovdqu	%ymm0, 256(%rsp)
    vpxor	%ymm0, %ymm10, %ymm1
    vpsrld	$12, %ymm1, %ymm9
    vpslld	$20, %ymm1, %ymm1
    vpor	%ymm1, %ymm9, %ymm12
    vpaddd	-32(%rsp), %ymm5, %ymm0
    vmovdqu	%ymm0, 224(%rsp)
    vpxor	%ymm4, %ymm0, %ymm1
    vpsrld	$12, %ymm1, %ymm9
    vpslld	$20, %ymm1, %ymm1
    vpor	%ymm1, %ymm9, %ymm9
    vpaddd	288(%rsp), %ymm15, %ymm1
    vpaddd	352(%rsp), %ymm3, %ymm0
    vpaddd	320(%rsp), %ymm2, %ymm5
    vpaddd	(%rsp), %ymm7, %ymm2
    vmovdqu	%ymm2, 288(%rsp)
    vpxor	%ymm2, %ymm11, %ymm10
    vpsrld	$12, %ymm10, %ymm11
    vpslld	$20, %ymm10, %ymm10
    vpor	%ymm11, %ymm10, %ymm6
    vpaddd	512(%rsp), %ymm8, %ymm8
    vpaddd	%ymm1, %ymm14, %ymm11
    vmovdqa	.LCPI16_8(%rip), %ymm15
    vpshufb	%ymm15, %ymm13, %ymm1
    vpshufb	%ymm15, %ymm11, %ymm3
    vpxor	%ymm1, %ymm3, %ymm4
    vmovdqu	%ymm4, 160(%rsp)
    vpaddd	%ymm0, %ymm12, %ymm13
    vmovdqu	64(%rsp), %ymm0
    vpshufb	%ymm15, %ymm0, %ymm1
    vpshufb	%ymm15, %ymm13, %ymm2
    vpxor	%ymm1, %ymm2, %ymm1
    vpaddd	%ymm5, %ymm9, %ymm5
    vmovdqu	32(%rsp), %ymm0
    vpshufb	%ymm15, %ymm0, %ymm0
    vpshufb	%ymm15, %ymm5, %ymm2
    vpxor	%ymm0, %ymm2, %ymm0
    vmovdqu	%ymm0, 512(%rsp)
    vpaddd	%ymm6, %ymm8, %ymm8
    vpshufb	%ymm15, %ymm7, %ymm2
    vpshufb	%ymm15, %ymm8, %ymm3
    vpxor	%ymm2, %ymm3, %ymm10
    vpaddd	192(%rsp), %ymm4, %ymm2
    vmovdqu	%ymm2, 352(%rsp)
    vpxor	%ymm2, %ymm14, %ymm2
    vpsrld	$7, %ymm2, %ymm3
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm3, %ymm2, %ymm2
    vmovdqu	%ymm2, 192(%rsp)
    vpaddd	256(%rsp), %ymm1, %ymm2
    vmovdqa	%ymm1, %ymm4
    vmovdqu	%ymm2, 320(%rsp)
    vpxor	%ymm2, %ymm12, %ymm2
    vpsrld	$7, %ymm2, %ymm3
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm3, %ymm2, %ymm14
    vpaddd	224(%rsp), %ymm0, %ymm15
    vpxor	%ymm9, %ymm15, %ymm2
    vpsrld	$7, %ymm2, %ymm3
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm3, %ymm2, %ymm12
    vpaddd	384(%rsp), %ymm11, %ymm3
    vpaddd	640(%rsp), %ymm13, %ymm7
    vpaddd	416(%rsp), %ymm5, %ymm1
    vpaddd	288(%rsp), %ymm10, %ymm2
    vpxor	%ymm6, %ymm2, %ymm6
    vpsrld	$7, %ymm6, %ymm9
    vpslld	$25, %ymm6, %ymm6
    vpor	%ymm6, %ymm9, %ymm9
    vpaddd	448(%rsp), %ymm8, %ymm5
    vpaddd	%ymm3, %ymm14, %ymm13
    vmovdqa	.LCPI16_2(%rip), %ymm11
    vpshufb	%ymm11, %ymm10, %ymm0
    vpshufb	%ymm11, %ymm13, %ymm3
    vpxor	%ymm0, %ymm3, %ymm10
    vmovdqu	%ymm10, 288(%rsp)
    vpaddd	%ymm7, %ymm12, %ymm8
    vmovdqu	160(%rsp), %ymm0
    vpshufb	%ymm11, %ymm0, %ymm0
    vpshufb	%ymm11, %ymm8, %ymm7
    vpxor	%ymm0, %ymm7, %ymm0
    vmovdqu	%ymm0, 160(%rsp)
    vpaddd	%ymm1, %ymm9, %ymm6
    vpshufb	%ymm11, %ymm4, %ymm1
    vpshufb	%ymm11, %ymm6, %ymm4
    vpxor	%ymm1, %ymm4, %ymm1
    vmovdqu	%ymm1, 224(%rsp)
    vmovdqu	192(%rsp), %ymm3
    vpaddd	%ymm3, %ymm5, %ymm7
    vmovdqu	512(%rsp), %ymm1
    vpshufb	%ymm11, %ymm1, %ymm4
    vpshufb	%ymm11, %ymm7, %ymm5
    vpxor	%ymm4, %ymm5, %ymm5
    vmovdqu	%ymm5, 256(%rsp)
    vpaddd	%ymm15, %ymm10, %ymm1
    vmovdqu	%ymm1, 384(%rsp)
    vpxor	%ymm1, %ymm14, %ymm4
    vpsrld	$12, %ymm4, %ymm10
    vpslld	$20, %ymm4, %ymm4
    vpor	%ymm4, %ymm10, %ymm11
    vpaddd	%ymm2, %ymm0, %ymm1
    vmovdqu	%ymm1, 416(%rsp)
    vpxor	%ymm1, %ymm12, %ymm2
    vpsrld	$12, %ymm2, %ymm10
    vpslld	$20, %ymm2, %ymm2
    vpor	%ymm2, %ymm10, %ymm10
    vpaddd	320(%rsp), %ymm5, %ymm2
    vmovdqu	%ymm2, 448(%rsp)
    vpxor	%ymm3, %ymm2, %ymm2
    vpsrld	$12, %ymm2, %ymm12
    vpslld	$20, %ymm2, %ymm2
    vpor	%ymm2, %ymm12, %ymm4
    vmovdqu	%ymm4, 320(%rsp)
    vpaddd	544(%rsp), %ymm13, %ymm14
    vpaddd	576(%rsp), %ymm8, %ymm1
    vpaddd	608(%rsp), %ymm6, %ymm15
    vmovdqu	224(%rsp), %ymm8
    vpaddd	352(%rsp), %ymm8, %ymm12
    vpxor	%ymm9, %ymm12, %ymm0
    vpsrld	$12, %ymm0, %ymm9
    vpslld	$20, %ymm0, %ymm0
    vpor	%ymm0, %ymm9, %ymm13
    vpaddd	480(%rsp), %ymm7, %ymm5
    vpaddd	%ymm11, %ymm14, %ymm9
    vmovdqa	.LCPI16_8(%rip), %ymm0
    vmovdqu	288(%rsp), %ymm2
    vpshufb	%ymm0, %ymm2, %ymm14
    vpshufb	%ymm0, %ymm9, %ymm6
    vpxor	%ymm6, %ymm14, %ymm2
    vpaddd	%ymm1, %ymm10, %ymm14
    vmovdqu	160(%rsp), %ymm1
    vpshufb	%ymm0, %ymm1, %ymm3
    vpshufb	%ymm0, %ymm14, %ymm6
    vpxor	%ymm3, %ymm6, %ymm1
    vpaddd	%ymm13, %ymm15, %ymm15
    vpshufb	%ymm0, %ymm8, %ymm3
    vpshufb	%ymm0, %ymm15, %ymm7
    vpxor	%ymm3, %ymm7, %ymm7
    vpaddd	%ymm4, %ymm5, %ymm6
    vmovdqu	256(%rsp), %ymm3
    vpshufb	%ymm0, %ymm3, %ymm3
    vpshufb	%ymm0, %ymm6, %ymm5
    vpxor	%ymm3, %ymm5, %ymm8
    vmovdqa	%ymm2, %ymm0
    vpaddd	384(%rsp), %ymm2, %ymm3
    vpxor	%ymm3, %ymm11, %ymm5
    vpsrld	$7, %ymm5, %ymm11
    vpslld	$25, %ymm5, %ymm5
    vpor	%ymm5, %ymm11, %ymm5
    vpaddd	416(%rsp), %ymm1, %ymm4
    vpxor	%ymm4, %ymm10, %ymm10
    vpsrld	$7, %ymm10, %ymm11
    vpslld	$25, %ymm10, %ymm10
    vpor	%ymm11, %ymm10, %ymm10
    vpaddd	%ymm7, %ymm12, %ymm11
    vpxor	%ymm13, %ymm11, %ymm12
    vpxor	%ymm9, %ymm11, %ymm9
    vmovdqu	%ymm9, (%rsp)
    vpaddd	448(%rsp), %ymm8, %ymm9
    vpxor	320(%rsp), %ymm9, %ymm2
    vpxor	%ymm14, %ymm9, %ymm13
    vpsrld	$7, %ymm2, %ymm9
    vpslld	$25, %ymm2, %ymm2
    vpor	%ymm2, %ymm9, %ymm2
    vpxor	%ymm3, %ymm15, %ymm11
    vpsrld	$7, %ymm12, %ymm3
    vpslld	$25, %ymm12, %ymm9
    vpor	%ymm3, %ymm9, %ymm3
    vpxor	%ymm4, %ymm6, %ymm4
    vpxor	%ymm1, %ymm2, %ymm6
    vpxor	%ymm7, %ymm5, %ymm5
    vpxor	%ymm10, %ymm8, %ymm8
    vpxor	%ymm0, %ymm3, %ymm7
    prefetcht0	256(%rcx,%r13)
    prefetcht0	256(%rdx,%r13)
    prefetcht0	256(%r10,%r13)
    prefetcht0	256(%r11,%r13)
    prefetcht0	256(%rbx,%r13)
    prefetcht0	256(%r14,%r13)
    prefetcht0	256(%r15,%r13)
    prefetcht0	256(%rdi,%r13)
    addq	$64, %r13
    movl	%r8d, %r9d
    cmpq	%r13, %rsi
    jne	.LBB16_1
    vmovdqu	(%rsp), %ymm1
    vpunpckldq	%ymm13, %ymm1, %ymm0
    vpunpckhdq	%ymm13, %ymm1, %ymm1
    vpunpckldq	%ymm4, %ymm11, %ymm2
    vpunpckhdq	%ymm4, %ymm11, %ymm3
    vpunpckldq	%ymm5, %ymm6, %ymm4
    vpunpckhdq	%ymm5, %ymm6, %ymm5
    vpunpckldq	%ymm7, %ymm8, %ymm6
    vpunpckhdq	%ymm7, %ymm8, %ymm7
    vpunpcklqdq	%ymm2, %ymm0, %ymm8
    vpunpckhqdq	%ymm2, %ymm0, %ymm0
    vpunpcklqdq	%ymm3, %ymm1, %ymm2
    vpunpckhqdq	%ymm3, %ymm1, %ymm1
    vpunpcklqdq	%ymm6, %ymm4, %ymm3
    vpunpckhqdq	%ymm6, %ymm4, %ymm4
    vpunpcklqdq	%ymm7, %ymm5, %ymm6
    vpunpckhqdq	%ymm7, %ymm5, %ymm5
    vinserti128	$1, %xmm3, %ymm8, %ymm7
    vperm2i128	$49, %ymm3, %ymm8, %ymm3
    vinserti128	$1, %xmm4, %ymm0, %ymm8
    vperm2i128	$49, %ymm4, %ymm0, %ymm0
    vinserti128	$1, %xmm6, %ymm2, %ymm4
    vperm2i128	$49, %ymm6, %ymm2, %ymm2
    vinserti128	$1, %xmm5, %ymm1, %ymm6
    vperm2i128	$49, %ymm5, %ymm1, %ymm1
    movq	1000(%rsp), %rax
    vmovdqu	%ymm7, (%rax)
    vmovdqu	%ymm8, 32(%rax)
    vmovdqu	%ymm4, 64(%rax)
    vmovdqu	%ymm6, 96(%rax)
    vmovdqu	%ymm3, 128(%rax)
    vmovdqu	%ymm0, 160(%rax)
    vmovdqu	%ymm2, 192(%rax)
    vmovdqu	%ymm1, 224(%rax)
    addq	$936, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    vzeroupper
    retq
.Lfunc_end16:
    .size	_RNvNtCs20BMoXMH99Z_6blake34avx25hash8, .Lfunc_end16-_RNvNtCs20BMoXMH99Z_6blake34avx25hash8
    .cfi_endproc

    .section	.text._RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj400_EB4_,"ax",@progbits
    .p2align	4
    .type	_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj400_EB4_,@function
_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj400_EB4_:
.Lfunc_begin17:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    subq	$88, %rsp
    .cfi_def_cfa_offset 144
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%rcx, %r14
    movq	%rdx, 16(%rsp)
    movq	%rsi, %r13
    movq	%rdi, %r15
    movq	144(%rsp), %rdx
    cmpq	$4, %rsi
    setae	%al
    cmpq	$127, %rdx
    seta	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    movl	%r8d, 12(%rsp)
    jne	.LBB17_3
    movzbl	%r8b, %ebp
    .p2align	4
.LBB17_2:
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movl	$16, %esi
    movq	%r15, %rdi
    movq	%rdx, %r12
    movq	24(%rsp), %rdx
    movq	%r14, %rcx
    xorl	%r8d, %r8d
    movl	%ebp, %r9d
    pushq	%rbx
    .cfi_adjust_cfa_offset 8
    pushq	$2
    .cfi_adjust_cfa_offset 8
    pushq	$1
    .cfi_adjust_cfa_offset 8
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse415hash4
    movq	%r12, %rdx
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    addq	$4, %r14
    addq	$-4, %r13
    addq	$32, %r15
    addq	$-128, %rdx
    subq	$-128, %rbx
    cmpq	$4, %r13
    jb	.LBB17_3
    cmpq	$127, %rdx
    ja	.LBB17_2
.LBB17_3:
    shrq	$5, %rdx
    cmpq	%rdx, %r13
    cmovbq	%r13, %rdx
    testq	%rdx, %rdx
    movq	16(%rsp), %rcx
    je	.LBB17_6
    movl	12(%rsp), %esi
    movl	%esi, %eax
    orb	$1, %al
    shlq	$3, %rdx
    xorl	%r12d, %r12d
    movzbl	%al, %eax
    movl	%eax, 28(%rsp)
    leaq	48(%rsp), %r13
    movzbl	%sil, %ebp
    orb	$2, %sil
    movzbl	%sil, %eax
    movl	%eax, 12(%rsp)
    movq	%r15, 40(%rsp)
    movq	%rdx, 32(%rsp)
    .p2align	4
.LBB17_5:
    movq	(%r15,%r12), %r15
    movups	(%rcx), %xmm0
    movups	16(%rcx), %xmm1
    movaps	%xmm1, 64(%rsp)
    movaps	%xmm0, 48(%rsp)
    movq	%r13, %rdi
    movq	%r15, %rsi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	28(%rsp), %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	64(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	128(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	192(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	256(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	320(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	384(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	448(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	512(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	576(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	640(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	704(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	768(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	832(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    leaq	896(%r15), %rsi
    movq	%r13, %rdi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	%ebp, %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    addq	$960, %r15
    movq	%r13, %rdi
    movq	%r15, %rsi
    movl	$64, %edx
    movq	%r14, %rcx
    movl	12(%rsp), %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    movq	16(%rsp), %rcx
    movq	32(%rsp), %rdx
    movq	40(%rsp), %r15
    movaps	48(%rsp), %xmm0
    movaps	64(%rsp), %xmm1
    movups	%xmm1, 16(%rbx,%r12,4)
    movups	%xmm0, (%rbx,%r12,4)
    incq	%r14
    addq	$8, %r12
    cmpq	%r12, %rdx
    jne	.LBB17_5
.LBB17_6:
    addq	$88, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end17:
    .size	_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj400_EB4_, .Lfunc_end17-_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj400_EB4_
    .cfi_endproc

    .section	.text._RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj400_EB4_,"ax",@progbits
    .p2align	4
    .type	_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj400_EB4_,@function
_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj400_EB4_:
.Lfunc_begin18:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	64(%rsp), %r15
    cmpq	$8, %rsi
    setae	%al
    cmpq	$256, %r15
    setae	%r9b
    movzbl	%r8b, %ebp
    testb	%r9b, %al
    je	.LBB18_2
    vmovups	(%rdx), %ymm0
    movl	$16, %esi
    movq	%rdi, %r14
    movq	%rdx, %r12
    movq	%rcx, %rdx
    movq	%rcx, %r13
    xorl	%ecx, %ecx
    movl	%ebp, %r8d
    movl	$1, %r9d
    pushq	%rbx
    .cfi_adjust_cfa_offset 8
    pushq	$2
    .cfi_adjust_cfa_offset 8
    callq	_RNvNtCs20BMoXMH99Z_6blake34avx25hash8
    xorl	%esi, %esi
    movq	%r14, %rdi
    movq	%r12, %rdx
    movq	%r13, %rcx
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    addq	$8, %rcx
    addq	$64, %rdi
    addq	$-256, %r15
    addq	$256, %rbx
.LBB18_2:
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movl	%ebp, %r8d
    movq	%rbx, %r9
    pushq	%r15
    .cfi_adjust_cfa_offset 8
    vzeroupper
    callq	_RINvNtCs20BMoXMH99Z_6blake35sse419hash_manyKj400_EB4_
    addq	$24, %rsp
    .cfi_adjust_cfa_offset -24
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end18:
    .size	_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj400_EB4_, .Lfunc_end18-_RINvNtCs20BMoXMH99Z_6blake34avx29hash_manyKj400_EB4_
    .cfi_endproc

    .section	.text._RNvNtNtNtCs8uuN1nrGffB_4core9core_arch3x865xsave7__xgetbv,"ax",@progbits
    .p2align	4
    .type	_RNvNtNtNtCs8uuN1nrGffB_4core9core_arch3x865xsave7__xgetbv,@function
_RNvNtNtNtCs8uuN1nrGffB_4core9core_arch3x865xsave7__xgetbv:
.Lfunc_begin19:
    .cfi_startproc
    xorl	%ecx, %ecx
    xgetbv
    shlq	$32, %rdx
    orq	%rdx, %rax
    retq
.Lfunc_end19:
    .size	_RNvNtNtNtCs8uuN1nrGffB_4core9core_arch3x865xsave7__xgetbv, .Lfunc_end19-_RNvNtNtNtCs8uuN1nrGffB_4core9core_arch3x865xsave7__xgetbv
    .cfi_endproc

    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0
.LCPI20_0:
    .long	1779033703
    .long	3144134277
    .long	1013904242
    .long	2773480762
    .section	.text._RNvMNtCs20BMoXMH99Z_6blake38platformNtB2_8Platform12compress_xof,"ax",@progbits
    .p2align	4
    .type	_RNvMNtCs20BMoXMH99Z_6blake38platformNtB2_8Platform12compress_xof,@function
_RNvMNtCs20BMoXMH99Z_6blake38platformNtB2_8Platform12compress_xof:
.Lfunc_begin20:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    subq	$104, %rsp
    .cfi_def_cfa_offset 160
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %rbx
    movzbl	160(%rsp), %eax
    movzbl	%sil, %ecx
    leal	-2(%rcx), %esi
    cmpl	$2, %esi
    jae	.LBB20_1
    movups	(%rdx), %xmm0
    movups	16(%rdx), %xmm1
    movzbl	%r8b, %edx
    movzbl	%al, %r8d
    movq	%rbx, %rsi
    movq	%r9, %rcx
    addq	$104, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    jmp	_RNvNtCs20BMoXMH99Z_6blake35sse4112compress_xof
.LBB20_1:
    .cfi_def_cfa_offset 160
    testl	%ecx, %ecx
    jne	.LBB20_4
    movl	(%rbx), %r14d
    movq	%r14, -16(%rsp)
    movl	4(%rbx), %ebp
    movl	%ebp, -108(%rsp)
    movl	8(%rbx), %r15d
    movq	%r15, (%rsp)
    movl	(%rdx), %r10d
    movq	%r10, 88(%rsp)
    movl	16(%rdx), %esi
    movl	%esi, 60(%rsp)
    movl	%r9d, %ecx
    shrq	$32, %r9
    leal	(%r10,%r14), %r13d
    addl	%esi, %r13d
    movq	%rdi, 96(%rsp)
    movl	%r13d, %edi
    xorl	%ecx, %edi
    roll	$16, %edi
    leal	1779033703(%rdi), %r11d
    xorl	%esi, %r11d
    roll	$20, %r11d
    addl	%ebp, %r13d
    addl	%r11d, %r13d
    movl	%r13d, %ecx
    xorl	%edi, %ecx
    roll	$24, %ecx
    movq	%rcx, -48(%rsp)
    addl	%edi, %ecx
    addl	$1779033703, %ecx
    movl	%ecx, -64(%rsp)
    xorl	%ecx, %r11d
    roll	$25, %r11d
    movzbl	%r8b, %r14d
    movl	4(%rdx), %esi
    movq	%rsi, 80(%rsp)
    movl	20(%rdx), %ecx
    movl	%ecx, 56(%rsp)
    leal	(%rsi,%r15), %r10d
    b3_add_xor_rol %ecx, %r10d, %r9d, 16
    leal	-1150833019(%r9), %ebp
    xorl	%ecx, %ebp
    roll	$20, %ebp
    movl	12(%rbx), %ecx
    movl	%ecx, 32(%rsp)
    addl	%ecx, %r10d
    addl	%ebp, %r10d
    movl	%r10d, %r15d
    xorl	%r9d, %r15d
    roll	$24, %r15d
    leal	(%r15,%r9), %ecx
    addl	$-1150833019, %ecx
    movl	%ecx, -80(%rsp)
    xorl	%ecx, %ebp
    roll	$25, %ebp
    movl	16(%rbx), %edi
    movq	%rdi, 16(%rsp)
    movl	8(%rdx), %esi
    movq	%rsi, 72(%rsp)
    movl	24(%rdx), %ecx
    movl	%ecx, 52(%rsp)
    addl	%esi, %edi
    b3_add_xor_rol %ecx, %edi, %r14d, 16
    leal	1013904242(%r14), %esi
    xorl	%ecx, %esi
    roll	$20, %esi
    movl	12(%rdx), %r9d
    movq	%r9, 64(%rsp)
    movl	28(%rdx), %ecx
    movl	%ecx, 48(%rsp)
    movl	20(%rbx), %edx
    movl	%edx, -120(%rsp)
    addl	%edx, %edi
    addl	%esi, %edi
    movl	%edi, %r8d
    xorl	%r14d, %r8d
    roll	$24, %r8d
    leal	(%r8,%r14), %edx
    addl	$1013904242, %edx
    movl	%edx, -32(%rsp)
    xorl	%edx, %esi
    roll	$25, %esi
    movl	24(%rbx), %r14d
    movq	%r14, -8(%rsp)
    leal	(%r9,%r14), %r12d
    addl	%ecx, %r12d
    movzbl	%al, %r9d
    xorl	%r12d, %r9d
    roll	$16, %r9d
    leal	-1521486534(%r9), %r14d
    xorl	%ecx, %r14d
    roll	$20, %r14d
    movl	28(%rbx), %eax
    movl	%eax, -88(%rsp)
    addl	%eax, %r12d
    addl	%r14d, %r12d
    movl	%r12d, %edx
    xorl	%r9d, %edx
    roll	$24, %edx
    addl	%edx, %r9d
    b3_add_xor_rol $-1521486534, %r9d, %r14d, 25
    movl	32(%rbx), %eax
    movl	%eax, -124(%rsp)
    addl	%eax, %r13d
    b3_add_xor_rol %ebp, %r13d, %edx, 16
    movl	-32(%rsp), %ecx
    b3_add_xor_rol %edx, %ecx, %ebp, 20
    movl	36(%rbx), %eax
    movl	%eax, -84(%rsp)
    addl	%eax, %r13d
    b3_add_xor_rol %ebp, %r13d, %edx, 24
    addl	%edx, %ecx
    movl	%ecx, -32(%rsp)
    xorl	%ecx, %ebp
    roll	$25, %ebp
    movl	40(%rbx), %eax
    movl	%eax, -96(%rsp)
    addl	%eax, %r10d
    addl	%esi, %r10d
    movq	-48(%rsp), %rcx
    xorl	%r10d, %ecx
    roll	$16, %ecx
    b3_add_xor_rol %ecx, %r9d, %esi, 20
    movl	44(%rbx), %eax
    movl	%eax, -100(%rsp)
    addl	%eax, %r10d
    b3_add_xor_rol %esi, %r10d, %ecx, 24
    addl	%ecx, %r9d
    movl	%r9d, -48(%rsp)
    xorl	%r9d, %esi
    roll	$25, %esi
    movl	48(%rbx), %eax
    movl	%eax, -92(%rsp)
    addl	%eax, %edi
    b3_add_xor_rol %r14d, %edi, %r15d, 16
    movl	-64(%rsp), %r9d
    b3_add_xor_rol %r15d, %r9d, %r14d, 20
    movl	52(%rbx), %eax
    movl	%eax, -116(%rsp)
    b3_mix_half %eax, %edi, %r14d, %r9d, %r15d, 24, 25
    movl	56(%rbx), %eax
    movl	%eax, -112(%rsp)
    movl	60(%rbx), %ebx
    movl	%ebx, -104(%rsp)
    addl	%eax, %r12d
    b3_add_xor_rol %r11d, %r12d, %r8d, 16
    movl	-80(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %r11d, 20
    b3_mix_half %ebx, %r12d, %r11d, %eax, %r8d, 24, 25
    b3_mix_half (%rsp), %r13d, %r11d, %r9d, %ecx, 16, 20
    addl	-8(%rsp), %r13d
    b3_add_xor_rol %r11d, %r13d, %ecx, 24
    addl	%ecx, %r9d
    movl	%r9d, -64(%rsp)
    xorl	%r9d, %r11d
    roll	$25, %r11d
    b3_mix_half 32(%rsp), %r10d, %ebp, %eax, %r15d, 16, 20
    addl	-96(%rsp), %r10d
    b3_add_xor_rol %ebp, %r10d, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -80(%rsp)
    xorl	%eax, %ebp
    roll	$25, %ebp
    addl	-88(%rsp), %edi
    b3_add_xor_rol %esi, %edi, %r8d, 16
    movl	-32(%rsp), %ebx
    b3_add_xor_rol %r8d, %ebx, %esi, 20
    b3_mix_half -16(%rsp), %edi, %esi, %ebx, %r8d, 24, 25
    addl	16(%rsp), %r12d
    b3_add_xor_rol %r14d, %r12d, %edx, 16
    movl	-48(%rsp), %r9d
    b3_add_xor_rol %edx, %r9d, %r14d, 20
    b3_mix_half -116(%rsp), %r12d, %r14d, %r9d, %edx, 24, 25
    b3_mix_half -108(%rsp), %r13d, %ebp, %ebx, %edx, 16, 20
    addl	-100(%rsp), %r13d
    b3_add_xor_rol %ebp, %r13d, %edx, 24
    addl	%edx, %ebx
    movl	%ebx, -32(%rsp)
    xorl	%ebx, %ebp
    roll	$25, %ebp
    addl	-92(%rsp), %r10d
    b3_add_xor_rol %esi, %r10d, %ecx, 16
    movl	%r9d, %eax
    b3_add_xor_rol %ecx, %eax, %esi, 20
    addl	-120(%rsp), %r10d
    b3_add_xor_rol %esi, %r10d, %ecx, 24
    addl	%ecx, %eax
    movl	%eax, -48(%rsp)
    movq	%rcx, %r9
    xorl	%eax, %esi
    roll	$25, %esi
    addl	-84(%rsp), %edi
    b3_add_xor_rol %r14d, %edi, %r15d, 16
    movl	-64(%rsp), %ebx
    b3_add_xor_rol %r15d, %ebx, %r14d, 20
    b3_mix_half -112(%rsp), %edi, %r14d, %ebx, %r15d, 24, 25
    addl	-104(%rsp), %r12d
    b3_add_xor_rol %r11d, %r12d, %r8d, 16
    movl	-80(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %r11d, 20
    b3_mix_half -124(%rsp), %r12d, %r11d, %eax, %r8d, 24, 25
    b3_mix_half 32(%rsp), %r13d, %r11d, %ebx, %r9d, 16, 20
    b3_mix_half 16(%rsp), %r13d, %r11d, %ebx, %r9d, 24, 25
    b3_mix_half -96(%rsp), %r10d, %ebp, %eax, %r15d, 16, 20
    addl	-92(%rsp), %r10d
    b3_add_xor_rol %ebp, %r10d, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -80(%rsp)
    xorl	%eax, %ebp
    roll	$25, %ebp
    addl	-116(%rsp), %edi
    b3_add_xor_rol %esi, %edi, %r8d, 16
    movl	-32(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %esi, 20
    addl	(%rsp), %edi
    b3_add_xor_rol %esi, %edi, %r8d, 24
    addl	%r8d, %eax
    xorl	%eax, %esi
    movl	%eax, %ecx
    roll	$25, %esi
    addl	-88(%rsp), %r12d
    b3_add_xor_rol %r14d, %r12d, %edx, 16
    movl	-48(%rsp), %eax
    b3_add_xor_rol %edx, %eax, %r14d, 20
    b3_mix_half -112(%rsp), %r12d, %r14d, %eax, %edx, 24, 25
    b3_mix_half -8(%rsp), %r13d, %ebp, %ecx, %edx, 16, 20
    addl	-120(%rsp), %r13d
    b3_add_xor_rol %ebp, %r13d, %edx, 24
    addl	%edx, %ecx
    movl	%ecx, -32(%rsp)
    xorl	%ecx, %ebp
    roll	$25, %ebp
    movl	-84(%rsp), %ecx
    b3_mix_half %ecx, %r10d, %esi, %eax, %r9d, 16, 20
    addl	-16(%rsp), %r10d
    b3_add_xor_rol %esi, %r10d, %r9d, 24
    addl	%r9d, %eax
    movl	%eax, -48(%rsp)
    xorl	%eax, %esi
    roll	$25, %esi
    b3_mix_half -100(%rsp), %edi, %r14d, %ebx, %r15d, 16, 20
    b3_mix_half -104(%rsp), %edi, %r14d, %ebx, %r15d, 24, 25
    addl	-124(%rsp), %r12d
    b3_add_xor_rol %r11d, %r12d, %r8d, 16
    movl	-80(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %r11d, 20
    b3_mix_half -108(%rsp), %r12d, %r11d, %eax, %r8d, 24, 25
    b3_mix_half -96(%rsp), %r13d, %r11d, %ebx, %r9d, 16, 20
    b3_mix_half -88(%rsp), %r13d, %r11d, %ebx, %r9d, 24, 25
    b3_mix_half -92(%rsp), %r10d, %ebp, %eax, %r15d, 16, 20
    addl	%ecx, %r10d
    b3_add_xor_rol %ebp, %r10d, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -80(%rsp)
    xorl	%eax, %ebp
    roll	$25, %ebp
    addl	-112(%rsp), %edi
    b3_add_xor_rol %esi, %edi, %r8d, 16
    movl	-32(%rsp), %ecx
    b3_add_xor_rol %r8d, %ecx, %esi, 20
    b3_mix_half 32(%rsp), %edi, %esi, %ecx, %r8d, 24, 25
    addl	-116(%rsp), %r12d
    b3_add_xor_rol %r14d, %r12d, %edx, 16
    movl	-48(%rsp), %eax
    b3_add_xor_rol %edx, %eax, %r14d, 20
    b3_mix_half -104(%rsp), %r12d, %r14d, %eax, %edx, 24, 25
    b3_mix_half 16(%rsp), %r13d, %ebp, %ecx, %edx, 16, 20
    addl	-16(%rsp), %r13d
    b3_add_xor_rol %ebp, %r13d, %edx, 24
    addl	%edx, %ecx
    movl	%ecx, -32(%rsp)
    xorl	%ecx, %ebp
    roll	$25, %ebp
    b3_mix_half -100(%rsp), %r10d, %esi, %eax, %r9d, 16, 20
    addl	(%rsp), %r10d
    b3_add_xor_rol %esi, %r10d, %r9d, 24
    addl	%r9d, %eax
    movl	%eax, -48(%rsp)
    xorl	%eax, %esi
    roll	$25, %esi
    b3_mix_half -120(%rsp), %edi, %r14d, %ebx, %r15d, 16, 20
    b3_mix_half -124(%rsp), %edi, %r14d, %ebx, %r15d, 24, 25
    addl	-108(%rsp), %r12d
    b3_add_xor_rol %r11d, %r12d, %r8d, 16
    movl	-80(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %r11d, 20
    b3_mix_half -8(%rsp), %r12d, %r11d, %eax, %r8d, 24, 25
    b3_mix_half -92(%rsp), %r13d, %r11d, %ebx, %r9d, 16, 20
    addl	-116(%rsp), %r13d
    b3_add_xor_rol %r11d, %r13d, %r9d, 24
    addl	%r9d, %ebx
    movl	%ebx, -64(%rsp)
    movq	%r9, %rcx
    xorl	%ebx, %r11d
    roll	$25, %r11d
    b3_mix_half -84(%rsp), %r10d, %ebp, %eax, %r15d, 16, 20
    addl	-100(%rsp), %r10d
    b3_add_xor_rol %ebp, %r10d, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -80(%rsp)
    xorl	%eax, %ebp
    roll	$25, %ebp
    addl	-104(%rsp), %edi
    b3_add_xor_rol %esi, %edi, %r8d, 16
    movl	-32(%rsp), %ebx
    b3_add_xor_rol %r8d, %ebx, %esi, 20
    b3_mix_half -96(%rsp), %edi, %esi, %ebx, %r8d, 24, 25
    addl	-112(%rsp), %r12d
    b3_add_xor_rol %r14d, %r12d, %edx, 16
    movl	-48(%rsp), %r9d
    b3_add_xor_rol %edx, %r9d, %r14d, 20
    b3_mix_half -124(%rsp), %r12d, %r14d, %r9d, %edx, 24, 25
    b3_mix_half -88(%rsp), %r13d, %ebp, %ebx, %edx, 16, 20
    b3_mix_half (%rsp), %r13d, %ebp, %ebx, %edx, 24, 25
    b3_mix_half -120(%rsp), %r10d, %esi, %r9d, %ecx, 16, 20
    b3_mix_half 32(%rsp), %r10d, %esi, %r9d, %ecx, 24, 25
    addl	-16(%rsp), %edi
    b3_add_xor_rol %r14d, %edi, %r15d, 16
    movl	-64(%rsp), %eax
    b3_add_xor_rol %r15d, %eax, %r14d, 20
    addl	-108(%rsp), %edi
    b3_add_xor_rol %r14d, %edi, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -64(%rsp)
    xorl	%eax, %r14d
    roll	$25, %r14d
    addl	-8(%rsp), %r12d
    b3_add_xor_rol %r11d, %r12d, %r8d, 16
    movl	-80(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %r11d, 20
    addl	16(%rsp), %r12d
    b3_add_xor_rol %r11d, %r12d, %r8d, 24
    addl	%r8d, %eax
    movl	%eax, -80(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    addl	-84(%rsp), %r13d
    b3_add_xor_rol %r11d, %r13d, %ecx, 16
    movl	-64(%rsp), %eax
    b3_add_xor_rol %ecx, %eax, %r11d, 20
    addl	-112(%rsp), %r13d
    b3_add_xor_rol %r11d, %r13d, %ecx, 24
    addl	%ecx, %eax
    movl	%eax, -64(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    addl	-100(%rsp), %r10d
    b3_add_xor_rol %ebp, %r10d, %r15d, 16
    movl	-80(%rsp), %eax
    b3_add_xor_rol %r15d, %eax, %ebp, 20
    b3_mix_half -120(%rsp), %r10d, %ebp, %eax, %r15d, 24, 25
    b3_mix_half -124(%rsp), %edi, %esi, %ebx, %r8d, 16, 20
    b3_mix_half -92(%rsp), %edi, %esi, %ebx, %r8d, 24, 25
    b3_mix_half -104(%rsp), %r12d, %r14d, %r9d, %edx, 16, 20
    b3_mix_half -108(%rsp), %r12d, %r14d, %r9d, %edx, 24, 25
    b3_mix_half -116(%rsp), %r13d, %ebp, %ebx, %edx, 16, 20
    addl	32(%rsp), %r13d
    addl	%ebp, %r13d
    xorl	%r13d, %edx
    addl	-100(%rsp), %r13d
    b3_mix_half -16(%rsp), %r10d, %esi, %r9d, %ecx, 16, 20
    addl	-96(%rsp), %r10d
    b3_add_xor_rol %esi, %r10d, %ecx, 24
    b3_mix_half 16(%rsp), %r12d, %r11d, %eax, %r8d, 16, 20
    addl	%ecx, %r9d
    movl	%r9d, -48(%rsp)
    addl	-88(%rsp), %r12d
    b3_add_xor_rol %r11d, %r12d, %r8d, 24
    addl	%r8d, %eax
    movl	%eax, -80(%rsp)
    xorl	%eax, %r11d
    roll	$25, %r11d
    addl	%r11d, %r13d
    xorl	%r13d, %ecx
    addl	-104(%rsp), %r13d
    roll	$24, %edx
    movl	%ebx, %eax
    addl	%edx, %eax
    movl	%eax, -32(%rsp)
    xorl	%eax, %ebp
    roll	$25, %ebp
    addl	(%rsp), %edi
    b3_add_xor_rol %r14d, %edi, %r15d, 16
    movl	-64(%rsp), %r9d
    b3_add_xor_rol %r15d, %r9d, %r14d, 20
    addl	-120(%rsp), %r10d
    movq	-8(%rsp), %rax
    addl	%eax, %edi
    b3_add_xor_rol %r14d, %edi, %r15d, 24
    addl	%r15d, %r9d
    addl	%ebp, %r10d
    xorl	%r10d, %r15d
    addl	-16(%rsp), %r10d
    addl	-108(%rsp), %edi
    movl	-48(%rsp), %ebx
    xorl	%ebx, %esi
    roll	$25, %esi
    addl	%esi, %edi
    xorl	%edi, %r8d
    addl	-84(%rsp), %edi
    xorl	%r9d, %r14d
    roll	$25, %r14d
    addl	-124(%rsp), %r12d
    addl	%r14d, %r12d
    xorl	%r12d, %edx
    addl	%eax, %r12d
    roll	$16, %ecx
    addl	%ecx, %r9d
    movl	%r9d, -64(%rsp)
    xorl	%r9d, %r11d
    roll	$20, %r11d
    addl	%r11d, %r13d
    xorl	%r13d, %ecx
    roll	$16, %r15d
    movl	-80(%rsp), %eax
    b3_add_xor_rol %r15d, %eax, %ebp, 20
    b3_add_xor_rol %ebp, %r10d, %r15d, 24
    addl	%r15d, %eax
    movl	%eax, -80(%rsp)
    xorl	%eax, %ebp
    roll	$25, %ebp
    roll	$16, %edx
    addl	%edx, %ebx
    xorl	%ebx, %r14d
    movl	%ebx, %r9d
    roll	$20, %r14d
    b3_add_xor_rol %r14d, %r12d, %edx, 24
    addl	-112(%rsp), %r13d
    addl	%edx, %r9d
    addl	%ebp, %r13d
    xorl	%r13d, %edx
    addl	-96(%rsp), %r13d
    addl	(%rsp), %r10d
    roll	$24, %ecx
    movl	-64(%rsp), %eax
    addl	%ecx, %eax
    roll	$16, %r8d
    movl	-32(%rsp), %ebx
    b3_add_xor_rol %r8d, %ebx, %esi, 20
    b3_add_xor_rol %esi, %edi, %r8d, 24
    b3_add_xor_rol %r8d, %ebx, %esi, 25
    addl	%esi, %r10d
    xorl	%r10d, %ecx
    addl	-92(%rsp), %r10d
    addl	32(%rsp), %edi
    xorl	%r9d, %r14d
    roll	$25, %r14d
    addl	%r14d, %edi
    xorl	%edi, %r15d
    addl	16(%rsp), %edi
    xorl	%eax, %r11d
    roll	$25, %r11d
    addl	-88(%rsp), %r12d
    addl	%r11d, %r12d
    xorl	%r12d, %r8d
    addl	-116(%rsp), %r12d
    roll	$16, %edx
    b3_add_xor_rol %edx, %ebx, %ebp, 20
    addl	%ebp, %r13d
    xorl	%r13d, %edx
    roll	$16, %r15d
    b3_add_xor_rol %r15d, %eax, %r14d, 20
    b3_add_xor_rol %r14d, %edi, %r15d, 24
    addl	%r15d, %eax
    xorl	%eax, %r14d
    xorl	%eax, %r13d
    xorl	88(%rsp), %eax
    movl	%eax, -64(%rsp)
    roll	$16, %ecx
    b3_add_xor_rol %ecx, %r9d, %esi, 20
    addl	%esi, %r10d
    xorl	%r10d, %ecx
    roll	$16, %r8d
    movl	-80(%rsp), %eax
    b3_add_xor_rol %r8d, %eax, %r11d, 20
    b3_add_xor_rol %r11d, %r12d, %r8d, 24
    addl	%r8d, %eax
    xorl	%eax, %r11d
    xorl	%eax, %r10d
    xorl	80(%rsp), %eax
    movl	%eax, -80(%rsp)
    roll	$24, %edx
    movl	%ebx, %eax
    addl	%edx, %eax
    xorl	%eax, %ebp
    xorl	%eax, %edi
    xorl	72(%rsp), %eax
    roll	$24, %ecx
    addl	%ecx, %r9d
    xorl	%r9d, %esi
    xorl	%r9d, %r12d
    xorl	64(%rsp), %r9d
    roll	$25, %r11d
    xorl	%ecx, %r11d
    xorl	60(%rsp), %ecx
    roll	$25, %ebp
    xorl	%r15d, %ebp
    xorl	56(%rsp), %r15d
    roll	$25, %esi
    xorl	%r8d, %esi
    xorl	52(%rsp), %r8d
    roll	$25, %r14d
    xorl	%edx, %r14d
    xorl	48(%rsp), %edx
    movq	96(%rsp), %rbx
    movl	%r13d, (%rbx)
    movl	%r10d, 4(%rbx)
    movl	%edi, 8(%rbx)
    movl	%r12d, 12(%rbx)
    movl	%r11d, 16(%rbx)
    movl	%ebp, 20(%rbx)
    movl	%esi, 24(%rbx)
    movl	%r14d, 28(%rbx)
    movl	-64(%rsp), %esi
    movl	%esi, 32(%rbx)
    movl	-80(%rsp), %esi
    movl	%esi, 36(%rbx)
    movl	%eax, 40(%rbx)
    movl	%r9d, 44(%rbx)
    movl	%ecx, 48(%rbx)
    movl	%r15d, 52(%rbx)
    movl	%r8d, 56(%rbx)
    movl	%edx, 60(%rbx)
    jmp	.LBB20_5
.LBB20_4:
    movdqu	(%rdx), %xmm4
    movdqa	%xmm4, -32(%rsp)
    movdqu	16(%rdx), %xmm2
    movq	%r9, %xmm0
    movzbl	%al, %eax
    movzbl	%r8b, %ecx
    movd	%ecx, %xmm1
    pinsrw	$2, %eax, %xmm1
    punpcklqdq	%xmm1, %xmm0
    movups	(%rbx), %xmm7
    movups	16(%rbx), %xmm6
    movups	32(%rbx), %xmm3
    movups	48(%rbx), %xmm12
    movaps	%xmm7, %xmm11
    shufps	$136, %xmm6, %xmm11
    movdqa	%xmm2, %xmm1
    movdqa	%xmm2, %xmm5
    movdqa	%xmm2, -48(%rsp)
    paddd	%xmm4, %xmm1
    paddd	%xmm11, %xmm1
    pxor	%xmm1, %xmm0
    movdqa	%xmm0, %xmm2
    psrld	$16, %xmm2
    pslld	$16, %xmm0
    por	%xmm2, %xmm0
    movdqa	.LCPI20_0(%rip), %xmm4
    paddd	%xmm0, %xmm4
    movdqa	%xmm4, %xmm2
    pxor	%xmm5, %xmm2
    movdqa	%xmm2, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm2
    por	%xmm5, %xmm2
    movaps	%xmm7, %xmm9
    shufps	$221, %xmm6, %xmm9
    movaps	%xmm6, -64(%rsp)
    paddd	%xmm9, %xmm1
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm0
    movdqa	%xmm0, %xmm5
    psrld	$8, %xmm5
    pslld	$24, %xmm0
    por	%xmm5, %xmm0
    paddd	%xmm0, %xmm4
    pxor	%xmm4, %xmm2
    movdqa	%xmm2, %xmm5
    psrld	$7, %xmm5
    pslld	$25, %xmm2
    por	%xmm5, %xmm2
    pshufd	$78, %xmm0, %xmm0
    pshufd	$57, %xmm4, %xmm4
    movaps	%xmm3, %xmm13
    shufps	$136, %xmm12, %xmm13
    paddd	%xmm13, %xmm1
    pshufd	$147, %xmm1, %xmm1
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm0
    movdqa	%xmm0, %xmm5
    psrld	$16, %xmm5
    pslld	$16, %xmm0
    por	%xmm5, %xmm0
    paddd	%xmm0, %xmm4
    pxor	%xmm4, %xmm2
    movdqa	%xmm2, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm2
    por	%xmm5, %xmm2
    movaps	%xmm3, %xmm14
    shufps	$125, %xmm12, %xmm14
    shufps	$210, %xmm14, %xmm14
    paddd	%xmm14, %xmm1
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm0
    movdqa	%xmm0, %xmm5
    psrld	$8, %xmm5
    pslld	$24, %xmm0
    por	%xmm5, %xmm0
    paddd	%xmm0, %xmm4
    pxor	%xmm4, %xmm2
    movdqa	%xmm2, %xmm5
    psrld	$7, %xmm5
    pslld	$25, %xmm2
    por	%xmm5, %xmm2
    pshufd	$78, %xmm0, %xmm0
    pshufd	$147, %xmm4, %xmm15
    pshufd	$57, %xmm1, %xmm4
    movaps	%xmm7, %xmm1
    shufps	$62, %xmm6, %xmm1
    paddd	%xmm4, %xmm1
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm0
    movdqa	%xmm0, %xmm4
    psrld	$16, %xmm4
    pslld	$16, %xmm0
    por	%xmm4, %xmm0
    paddd	%xmm0, %xmm15
    pxor	%xmm15, %xmm2
    movdqa	%xmm2, %xmm4
    psrld	$12, %xmm4
    pslld	$20, %xmm2
    por	%xmm4, %xmm2
    movaps	%xmm3, %xmm4
    shufps	$104, %xmm12, %xmm4
    movaps	%xmm4, %xmm5
    shufps	$237, %xmm5, %xmm5
    movaps	%xmm5, 32(%rsp)
    movaps	%xmm11, %xmm6
    shufps	$227, %xmm11, %xmm11
    unpcklps	%xmm5, %xmm11
    paddd	%xmm1, %xmm11
    paddd	%xmm2, %xmm11
    pxor	%xmm11, %xmm0
    movdqa	%xmm0, %xmm1
    psrld	$8, %xmm1
    pslld	$24, %xmm0
    por	%xmm1, %xmm0
    paddd	%xmm0, %xmm15
    pxor	%xmm15, %xmm2
    movdqa	%xmm2, %xmm1
    psrld	$7, %xmm1
    pslld	$25, %xmm2
    por	%xmm1, %xmm2
    shufps	$214, %xmm9, %xmm6
    movaps	%xmm6, -80(%rsp)
    movlhps	%xmm9, %xmm14
    shufps	$228, %xmm14, %xmm12
    punpcklqdq	%xmm7, %xmm1
    punpckhdq	%xmm9, %xmm1
    movdqa	%xmm1, (%rsp)
    movaps	%xmm3, %xmm10
    shufps	$36, %xmm14, %xmm10
    movaps	%xmm9, %xmm6
    movaps	%xmm9, %xmm5
    unpckhps	%xmm14, %xmm9
    shufps	$36, %xmm12, %xmm14
    pshufd	$147, %xmm11, %xmm11
    pshufd	$78, %xmm0, %xmm0
    movaps	%xmm14, %xmm12
    shufps	$120, %xmm14, %xmm12
    paddd	%xmm12, %xmm11
    paddd	%xmm2, %xmm11
    pxor	%xmm11, %xmm0
    movdqa	%xmm0, %xmm8
    psrld	$16, %xmm8
    pslld	$16, %xmm0
    por	%xmm8, %xmm0
    pshufd	$57, %xmm15, %xmm8
    paddd	%xmm0, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm15
    psrld	$12, %xmm15
    pslld	$20, %xmm2
    por	%xmm15, %xmm2
    movaps	%xmm3, %xmm15
    movaps	-64(%rsp), %xmm1
    shufps	$19, %xmm1, %xmm15
    unpckhpd	%xmm13, %xmm14
    shufps	$140, %xmm15, %xmm13
    shufps	$120, %xmm13, %xmm13
    paddd	%xmm11, %xmm13
    paddd	%xmm2, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm11
    psrld	$8, %xmm11
    pslld	$24, %xmm0
    por	%xmm11, %xmm0
    paddd	%xmm0, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm11
    psrld	$7, %xmm11
    pslld	$25, %xmm2
    por	%xmm11, %xmm2
    pshufd	$57, %xmm13, %xmm11
    shufps	$221, %xmm4, %xmm6
    shufps	$120, %xmm6, %xmm6
    paddd	%xmm11, %xmm6
    pshufd	$78, %xmm0, %xmm11
    paddd	%xmm2, %xmm6
    pxor	%xmm6, %xmm11
    movdqa	%xmm11, %xmm0
    psrld	$16, %xmm0
    pslld	$16, %xmm11
    por	%xmm0, %xmm11
    pshufd	$147, %xmm8, %xmm8
    paddd	%xmm11, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$12, %xmm0
    pslld	$20, %xmm2
    por	%xmm0, %xmm2
    pshufd	$237, %xmm14, %xmm0
    movdqa	%xmm0, 16(%rsp)
    movdqa	-80(%rsp), %xmm13
    punpckldq	%xmm0, %xmm13
    paddd	%xmm6, %xmm13
    paddd	%xmm2, %xmm13
    pxor	%xmm13, %xmm11
    movdqa	%xmm11, %xmm6
    psrld	$8, %xmm6
    pslld	$24, %xmm11
    por	%xmm6, %xmm11
    paddd	%xmm11, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm6
    psrld	$7, %xmm6
    pslld	$25, %xmm2
    por	%xmm6, %xmm2
    movaps	%xmm3, %xmm6
    movaps	%xmm1, %xmm0
    shufps	$229, %xmm1, %xmm6
    movaps	%xmm3, %xmm15
    shufps	$44, %xmm6, %xmm15
    unpcklps	(%rsp), %xmm12
    movaps	%xmm3, %xmm1
    shufps	$207, %xmm0, %xmm1
    movaps	%xmm12, %xmm6
    shufps	$46, %xmm1, %xmm6
    pshufd	$147, %xmm13, %xmm0
    pshufd	$78, %xmm11, %xmm13
    movaps	%xmm6, %xmm1
    shufps	$44, %xmm15, %xmm6
    movaps	%xmm15, %xmm11
    shufps	$120, %xmm15, %xmm11
    paddd	%xmm11, %xmm0
    paddd	%xmm2, %xmm0
    pxor	%xmm0, %xmm13
    movdqa	%xmm13, %xmm15
    psrld	$16, %xmm15
    pslld	$16, %xmm13
    por	%xmm15, %xmm13
    pshufd	$57, %xmm8, %xmm8
    paddd	%xmm13, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm15
    psrld	$12, %xmm15
    pslld	$20, %xmm2
    por	%xmm15, %xmm2
    pshufd	$30, %xmm12, %xmm15
    paddd	%xmm0, %xmm15
    paddd	%xmm2, %xmm15
    pxor	%xmm15, %xmm13
    movdqa	%xmm13, %xmm0
    psrld	$8, %xmm0
    pslld	$24, %xmm13
    por	%xmm0, %xmm13
    paddd	%xmm13, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$7, %xmm0
    pslld	$25, %xmm2
    por	%xmm0, %xmm2
    pshufd	$57, %xmm15, %xmm0
    movaps	%xmm4, %xmm15
    shufps	$221, %xmm14, %xmm15
    shufps	$120, %xmm15, %xmm15
    paddd	%xmm0, %xmm15
    pshufd	$78, %xmm13, %xmm0
    paddd	%xmm2, %xmm15
    pxor	%xmm15, %xmm0
    movdqa	%xmm0, %xmm13
    psrld	$16, %xmm13
    pslld	$16, %xmm0
    por	%xmm13, %xmm0
    pshufd	$147, %xmm8, %xmm8
    paddd	%xmm0, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm13
    psrld	$12, %xmm13
    pslld	$20, %xmm2
    por	%xmm13, %xmm2
    movaps	%xmm10, %xmm13
    shufps	$237, %xmm10, %xmm13
    shufps	$215, %xmm5, %xmm5
    unpcklps	%xmm13, %xmm5
    paddd	%xmm15, %xmm5
    paddd	%xmm2, %xmm5
    pxor	%xmm5, %xmm0
    movdqa	%xmm0, %xmm13
    psrld	$8, %xmm13
    pslld	$24, %xmm0
    por	%xmm13, %xmm0
    paddd	%xmm0, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm13
    psrld	$7, %xmm13
    pslld	$25, %xmm2
    por	%xmm13, %xmm2
    pshufd	$147, %xmm5, %xmm13
    pshufd	$78, %xmm0, %xmm5
    shufps	$120, %xmm1, %xmm1
    paddd	%xmm1, %xmm13
    paddd	%xmm2, %xmm13
    pxor	%xmm13, %xmm5
    movdqa	%xmm5, %xmm0
    psrld	$16, %xmm0
    pslld	$16, %xmm5
    por	%xmm0, %xmm5
    pshufd	$57, %xmm8, %xmm8
    paddd	%xmm5, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$12, %xmm0
    pslld	$20, %xmm2
    por	%xmm0, %xmm2
    movaps	%xmm7, %xmm0
    shufps	$226, %xmm0, %xmm0
    unpcklps	%xmm0, %xmm11
    pshufd	$30, %xmm11, %xmm0
    paddd	%xmm13, %xmm0
    paddd	%xmm2, %xmm0
    pxor	%xmm0, %xmm5
    movdqa	%xmm5, %xmm13
    psrld	$8, %xmm13
    pslld	$24, %xmm5
    por	%xmm13, %xmm5
    paddd	%xmm5, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm13
    psrld	$7, %xmm13
    pslld	$25, %xmm2
    por	%xmm13, %xmm2
    pshufd	$57, %xmm0, %xmm0
    movaps	%xmm14, %xmm13
    shufps	$221, %xmm10, %xmm13
    shufps	$120, %xmm13, %xmm13
    paddd	%xmm0, %xmm13
    pshufd	$78, %xmm5, %xmm15
    paddd	%xmm2, %xmm13
    pxor	%xmm13, %xmm15
    movdqa	%xmm15, %xmm0
    psrld	$16, %xmm0
    pslld	$16, %xmm15
    por	%xmm0, %xmm15
    pshufd	$147, %xmm8, %xmm5
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$12, %xmm0
    pslld	$20, %xmm2
    por	%xmm0, %xmm2
    shufps	$237, %xmm6, %xmm6
    shufps	$215, %xmm4, %xmm4
    movaps	%xmm4, %xmm8
    unpcklps	%xmm6, %xmm8
    paddd	%xmm13, %xmm8
    paddd	%xmm2, %xmm8
    pxor	%xmm8, %xmm15
    movdqa	%xmm15, %xmm0
    psrld	$8, %xmm0
    pslld	$24, %xmm15
    por	%xmm0, %xmm15
    paddd	%xmm15, %xmm5
    pxor	%xmm5, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$7, %xmm0
    pslld	$25, %xmm2
    por	%xmm0, %xmm2
    movaps	%xmm10, %xmm13
    shufps	$61, %xmm3, %xmm13
    shufps	$179, %xmm12, %xmm3
    shufps	$255, -64(%rsp), %xmm12
    movaps	%xmm11, %xmm6
    shufps	$46, %xmm12, %xmm6
    pshufd	$147, %xmm8, %xmm12
    pshufd	$78, %xmm15, %xmm8
    shufps	$120, %xmm6, %xmm6
    paddd	%xmm6, %xmm12
    paddd	%xmm2, %xmm12
    pxor	%xmm12, %xmm8
    movdqa	%xmm8, %xmm0
    psrld	$16, %xmm0
    pslld	$16, %xmm8
    por	%xmm0, %xmm8
    pshufd	$57, %xmm5, %xmm15
    paddd	%xmm8, %xmm15
    pxor	%xmm15, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$12, %xmm0
    pslld	$20, %xmm2
    por	%xmm0, %xmm2
    shufps	$235, %xmm7, %xmm7
    unpcklps	%xmm7, %xmm1
    pshufd	$30, %xmm1, %xmm5
    paddd	%xmm5, %xmm12
    paddd	%xmm2, %xmm12
    pxor	%xmm12, %xmm8
    movdqa	%xmm8, %xmm0
    psrld	$8, %xmm0
    pslld	$24, %xmm8
    por	%xmm0, %xmm8
    paddd	%xmm8, %xmm15
    pxor	%xmm15, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$7, %xmm0
    pslld	$25, %xmm2
    por	%xmm0, %xmm2
    pshufd	$57, %xmm12, %xmm0
    shufps	$120, %xmm13, %xmm13
    paddd	%xmm0, %xmm13
    pshufd	$78, %xmm8, %xmm12
    paddd	%xmm2, %xmm13
    pxor	%xmm13, %xmm12
    movdqa	%xmm12, %xmm0
    psrld	$16, %xmm0
    pslld	$16, %xmm12
    por	%xmm0, %xmm12
    pshufd	$147, %xmm15, %xmm8
    paddd	%xmm12, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$12, %xmm0
    pslld	$20, %xmm2
    por	%xmm0, %xmm2
    pshufd	$215, %xmm14, %xmm7
    movdqa	%xmm7, %xmm0
    punpckldq	%xmm9, %xmm0
    paddd	%xmm13, %xmm0
    paddd	%xmm2, %xmm0
    pxor	%xmm0, %xmm12
    movdqa	%xmm12, %xmm9
    psrld	$8, %xmm9
    pslld	$24, %xmm12
    por	%xmm9, %xmm12
    paddd	%xmm12, %xmm8
    pxor	%xmm8, %xmm2
    movdqa	%xmm2, %xmm9
    psrld	$7, %xmm9
    pslld	$25, %xmm2
    por	%xmm9, %xmm2
    punpcklqdq	%xmm4, %xmm5
    movaps	%xmm11, %xmm9
    shufps	$59, %xmm1, %xmm9
    shufps	$136, %xmm9, %xmm5
    pshufd	$147, %xmm0, %xmm13
    pshufd	$78, %xmm12, %xmm0
    paddd	%xmm5, %xmm13
    paddd	%xmm2, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm9
    psrld	$16, %xmm9
    pslld	$16, %xmm0
    por	%xmm9, %xmm0
    pshufd	$57, %xmm8, %xmm9
    paddd	%xmm0, %xmm9
    pxor	%xmm9, %xmm2
    movdqa	%xmm2, %xmm8
    psrld	$12, %xmm8
    pslld	$20, %xmm2
    por	%xmm8, %xmm2
    punpckhdq	-80(%rsp), %xmm4
    punpckldq	%xmm4, %xmm6
    pshufd	$30, %xmm6, %xmm4
    paddd	%xmm4, %xmm13
    paddd	%xmm2, %xmm13
    pxor	%xmm13, %xmm0
    movdqa	%xmm0, %xmm8
    psrld	$8, %xmm8
    pslld	$24, %xmm0
    por	%xmm8, %xmm0
    paddd	%xmm0, %xmm9
    pxor	%xmm9, %xmm2
    movdqa	%xmm2, %xmm8
    psrld	$7, %xmm8
    pslld	$25, %xmm2
    por	%xmm8, %xmm2
    pshufd	$78, %xmm0, %xmm8
    pshufd	$147, %xmm9, %xmm9
    pshufd	$57, %xmm13, %xmm0
    shufps	$120, %xmm3, %xmm3
    paddd	%xmm0, %xmm3
    paddd	%xmm2, %xmm3
    pxor	%xmm3, %xmm8
    movdqa	%xmm8, %xmm0
    psrld	$16, %xmm0
    pslld	$16, %xmm8
    por	%xmm0, %xmm8
    paddd	%xmm8, %xmm9
    pxor	%xmm9, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$12, %xmm0
    pslld	$20, %xmm2
    por	%xmm0, %xmm2
    pshufd	$155, %xmm11, %xmm0
    shufps	$231, %xmm10, %xmm10
    unpcklps	%xmm0, %xmm10
    paddd	%xmm3, %xmm10
    paddd	%xmm2, %xmm10
    pxor	%xmm10, %xmm8
    movdqa	%xmm8, %xmm0
    psrld	$8, %xmm0
    pslld	$24, %xmm8
    por	%xmm0, %xmm8
    paddd	%xmm8, %xmm9
    pxor	%xmm9, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$7, %xmm0
    pslld	$25, %xmm2
    por	%xmm0, %xmm2
    punpcklqdq	%xmm7, %xmm4
    shufps	$255, %xmm6, %xmm1
    shufps	$136, %xmm1, %xmm4
    pshufd	$147, %xmm10, %xmm0
    pshufd	$78, %xmm8, %xmm1
    pshufd	$57, %xmm9, %xmm3
    paddd	%xmm0, %xmm4
    paddd	%xmm2, %xmm4
    pxor	%xmm4, %xmm1
    movdqa	%xmm1, %xmm0
    psrld	$16, %xmm0
    pslld	$16, %xmm1
    por	%xmm0, %xmm1
    paddd	%xmm1, %xmm3
    pxor	%xmm3, %xmm2
    movdqa	%xmm2, %xmm0
    psrld	$12, %xmm0
    pslld	$20, %xmm2
    por	%xmm0, %xmm2
    movdqa	16(%rsp), %xmm0
    punpckldq	32(%rsp), %xmm0
    punpckldq	%xmm0, %xmm5
    pshufd	$30, %xmm5, %xmm0
    paddd	%xmm4, %xmm0
    paddd	%xmm2, %xmm0
    pxor	%xmm0, %xmm1
    movdqa	%xmm1, %xmm4
    psrld	$8, %xmm4
    pslld	$24, %xmm1
    por	%xmm4, %xmm1
    paddd	%xmm1, %xmm3
    pxor	%xmm3, %xmm2
    movdqa	%xmm2, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm2
    por	%xmm4, %xmm2
    pshufd	$57, %xmm0, %xmm0
    pshufd	$147, %xmm3, %xmm3
    pxor	%xmm3, %xmm0
    movdqa	-32(%rsp), %xmm4
    pxor	%xmm3, %xmm4
    pshufd	$78, %xmm1, %xmm1
    pxor	%xmm1, %xmm2
    movdqa	-48(%rsp), %xmm3
    pxor	%xmm1, %xmm3
    movdqu	%xmm0, (%rdi)
    movdqu	%xmm2, 16(%rdi)
    movdqu	%xmm4, 32(%rdi)
    movdqu	%xmm3, 48(%rdi)
.LBB20_5:
    addq	$104, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end20:
    .size	_RNvMNtCs20BMoXMH99Z_6blake38platformNtB2_8Platform12compress_xof, .Lfunc_end20-_RNvMNtCs20BMoXMH99Z_6blake38platformNtB2_8Platform12compress_xof
    .cfi_endproc

    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0
.LCPI21_0:
    .byte	2
    .byte	3
    .byte	0
    .byte	1
    .byte	6
    .byte	7
    .byte	4
    .byte	5
    .byte	10
    .byte	11
    .byte	8
    .byte	9
    .byte	14
    .byte	15
    .byte	12
    .byte	13
.LCPI21_1:
    .long	1779033703
    .long	3144134277
    .long	1013904242
    .long	2773480762
.LCPI21_2:
    .byte	1
    .byte	2
    .byte	3
    .byte	0
    .byte	5
    .byte	6
    .byte	7
    .byte	4
    .byte	9
    .byte	10
    .byte	11
    .byte	8
    .byte	13
    .byte	14
    .byte	15
    .byte	12
.LCPI21_3:
    .byte	10
    .byte	11
    .byte	8
    .byte	9
    .byte	14
    .byte	15
    .byte	12
    .byte	13
    .byte	2
    .byte	3
    .byte	0
    .byte	1
    .byte	6
    .byte	7
    .byte	4
    .byte	5
    .section	.text._RNvNtCs20BMoXMH99Z_6blake35sse4112compress_xof,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs20BMoXMH99Z_6blake35sse4112compress_xof,@function
_RNvNtCs20BMoXMH99Z_6blake35sse4112compress_xof:
.Lfunc_begin21:
    .cfi_startproc
    pushq	%rax
    .cfi_def_cfa_offset 16
    movdqa	%xmm1, -32(%rsp)
    movdqa	%xmm0, -16(%rsp)
    movzbl	%dl, %eax
    movzbl	%r8b, %edx
    movq	%rcx, %xmm2
    pinsrd	$2, %eax, %xmm2
    pinsrd	$3, %edx, %xmm2
    movups	(%rsi), %xmm3
    movups	16(%rsi), %xmm9
    movups	32(%rsi), %xmm12
    movups	48(%rsi), %xmm13
    movaps	%xmm3, %xmm14
    movaps	%xmm3, %xmm7
    movaps	%xmm3, -48(%rsp)
    shufps	$136, %xmm9, %xmm14
    movaps	%xmm9, -112(%rsp)
    movdqa	%xmm1, %xmm6
    paddd	%xmm0, %xmm6
    paddd	%xmm14, %xmm6
    pxor	%xmm6, %xmm2
    movdqa	.LCPI21_0(%rip), %xmm15
    pshufb	%xmm15, %xmm2
    movdqa	.LCPI21_1(%rip), %xmm5
    paddd	%xmm2, %xmm5
    movdqa	%xmm5, %xmm3
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$12, %xmm4
    pslld	$20, %xmm3
    por	%xmm4, %xmm3
    movaps	%xmm7, %xmm0
    shufps	$221, %xmm9, %xmm0
    paddd	%xmm0, %xmm6
    movaps	%xmm0, %xmm10
    paddd	%xmm3, %xmm6
    movdqa	.LCPI21_2(%rip), %xmm8
    movdqa	%xmm6, %xmm4
    pshufb	%xmm8, %xmm4
    pshufb	%xmm8, %xmm2
    pxor	%xmm4, %xmm2
    paddd	%xmm2, %xmm5
    pxor	%xmm5, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm3
    por	%xmm4, %xmm3
    movaps	%xmm12, %xmm9
    shufps	$136, %xmm13, %xmm9
    paddd	%xmm9, %xmm6
    pshufd	$147, %xmm6, %xmm0
    paddd	%xmm3, %xmm0
    movdqa	%xmm0, %xmm4
    pshufb	%xmm15, %xmm4
    movdqa	.LCPI21_3(%rip), %xmm7
    pshufb	%xmm7, %xmm2
    pxor	%xmm4, %xmm2
    pshufd	$57, %xmm5, %xmm5
    paddd	%xmm2, %xmm5
    pxor	%xmm5, %xmm3
    movdqa	%xmm3, %xmm1
    psrld	$12, %xmm1
    pslld	$20, %xmm3
    por	%xmm1, %xmm3
    movaps	%xmm12, %xmm11
    shufps	$125, %xmm13, %xmm11
    movaps	%xmm11, %xmm4
    shufps	$210, %xmm11, %xmm4
    paddd	%xmm4, %xmm0
    paddd	%xmm3, %xmm0
    movdqa	%xmm0, %xmm1
    pshufb	%xmm8, %xmm1
    pshufb	%xmm8, %xmm2
    pxor	%xmm1, %xmm2
    paddd	%xmm2, %xmm5
    pxor	%xmm5, %xmm3
    movdqa	%xmm3, %xmm1
    psrld	$7, %xmm1
    pslld	$25, %xmm3
    por	%xmm1, %xmm3
    movaps	%xmm14, %xmm1
    shufps	$214, %xmm10, %xmm1
    movaps	%xmm10, -80(%rsp)
    paddd	%xmm1, %xmm0
    pshufd	$57, %xmm0, %xmm6
    paddd	%xmm3, %xmm6
    movdqa	%xmm6, %xmm0
    pshufb	%xmm15, %xmm0
    movdqa	%xmm15, %xmm8
    pshufb	%xmm7, %xmm2
    pxor	%xmm0, %xmm2
    pshufd	$147, %xmm5, %xmm0
    paddd	%xmm2, %xmm0
    pxor	%xmm0, %xmm3
    movdqa	%xmm3, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm3
    por	%xmm5, %xmm3
    movaps	%xmm12, %xmm5
    shufps	$104, %xmm13, %xmm5
    movaps	%xmm5, -128(%rsp)
    movaps	%xmm14, %xmm15
    shufps	$211, %xmm5, %xmm15
    shufps	$216, %xmm15, %xmm15
    paddd	%xmm15, %xmm6
    paddd	%xmm3, %xmm6
    pshufd	$147, %xmm6, %xmm5
    movdqa	.LCPI21_2(%rip), %xmm7
    pshufb	%xmm7, %xmm6
    pshufb	%xmm7, %xmm2
    pxor	%xmm6, %xmm2
    paddd	%xmm2, %xmm0
    pxor	%xmm0, %xmm3
    movdqa	%xmm3, %xmm6
    psrld	$7, %xmm6
    pslld	$25, %xmm3
    por	%xmm6, %xmm3
    movlhps	%xmm10, %xmm4
    pshufd	$104, %xmm4, %xmm7
    movdqa	%xmm7, %xmm6
    pblendw	$48, %xmm9, %xmm6
    paddd	%xmm5, %xmm6
    paddd	%xmm3, %xmm6
    movdqa	%xmm6, %xmm4
    pshufb	%xmm8, %xmm4
    movdqa	%xmm8, %xmm10
    movdqa	.LCPI21_3(%rip), %xmm8
    pshufb	%xmm8, %xmm2
    pxor	%xmm4, %xmm2
    pshufd	$57, %xmm0, %xmm4
    paddd	%xmm2, %xmm4
    pxor	%xmm4, %xmm3
    movdqa	%xmm3, %xmm0
    psrld	$12, %xmm0
    pslld	$20, %xmm3
    por	%xmm0, %xmm3
    movaps	%xmm12, %xmm0
    blendps	$3, -112(%rsp), %xmm0
    shufps	$124, %xmm0, %xmm9
    shufps	$120, %xmm9, %xmm9
    paddd	%xmm9, %xmm6
    paddd	%xmm3, %xmm6
    pshufd	$57, %xmm6, %xmm0
    movdqa	.LCPI21_2(%rip), %xmm5
    pshufb	%xmm5, %xmm6
    pshufb	%xmm5, %xmm2
    pxor	%xmm6, %xmm2
    paddd	%xmm2, %xmm4
    pxor	%xmm4, %xmm3
    movdqa	%xmm3, %xmm5
    psrld	$7, %xmm5
    pslld	$25, %xmm3
    por	%xmm5, %xmm3
    movhlps	%xmm1, %xmm1
    movaps	%xmm12, %xmm6
    movaps	%xmm13, -96(%rsp)
    shufps	$88, %xmm13, %xmm6
    blendps	$9, %xmm1, %xmm6
    paddd	%xmm0, %xmm6
    paddd	%xmm3, %xmm6
    movdqa	%xmm6, %xmm0
    pshufb	%xmm10, %xmm0
    pshufb	%xmm8, %xmm2
    movdqa	%xmm8, %xmm10
    pxor	%xmm0, %xmm2
    pshufd	$147, %xmm4, %xmm0
    paddd	%xmm2, %xmm0
    pxor	%xmm0, %xmm3
    movdqa	%xmm3, %xmm1
    psrld	$12, %xmm1
    pslld	$20, %xmm3
    por	%xmm1, %xmm3
    shufps	$134, %xmm13, %xmm14
    movaps	%xmm14, %xmm1
    shufps	$216, %xmm14, %xmm1
    paddd	%xmm1, %xmm6
    paddd	%xmm3, %xmm6
    pshufd	$147, %xmm6, %xmm5
    movdqa	.LCPI21_2(%rip), %xmm8
    pshufb	%xmm8, %xmm6
    pshufb	%xmm8, %xmm2
    pxor	%xmm6, %xmm2
    paddd	%xmm2, %xmm0
    pxor	%xmm0, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm3
    por	%xmm4, %xmm3
    punpcklqdq	%xmm15, %xmm9
    pshufd	$104, %xmm9, %xmm4
    movdqa	%xmm4, %xmm6
    insertps	$96, %xmm12, %xmm6
    paddd	%xmm5, %xmm6
    paddd	%xmm3, %xmm6
    movdqa	%xmm6, %xmm5
    movdqa	.LCPI21_0(%rip), %xmm13
    pshufb	%xmm13, %xmm5
    pshufb	%xmm10, %xmm2
    pxor	%xmm5, %xmm2
    pshufd	$57, %xmm0, %xmm9
    paddd	%xmm2, %xmm9
    pxor	%xmm9, %xmm3
    movdqa	%xmm3, %xmm0
    psrld	$12, %xmm0
    pslld	$20, %xmm3
    por	%xmm0, %xmm3
    movdqa	%xmm15, %xmm0
    movdqa	-80(%rsp), %xmm10
    punpckhdq	%xmm10, %xmm0
    punpckldq	%xmm0, %xmm7
    pshufd	$30, %xmm7, %xmm0
    paddd	%xmm0, %xmm6
    paddd	%xmm3, %xmm6
    pshufd	$57, %xmm6, %xmm5
    pshufb	%xmm8, %xmm6
    pshufb	%xmm8, %xmm2
    pxor	%xmm6, %xmm2
    paddd	%xmm2, %xmm9
    pxor	%xmm9, %xmm3
    movdqa	%xmm3, %xmm6
    psrld	$7, %xmm6
    pslld	$25, %xmm3
    por	%xmm6, %xmm3
    movaps	%xmm12, %xmm6
    movaps	%xmm12, -64(%rsp)
    movaps	-96(%rsp), %xmm7
    shufps	$106, %xmm7, %xmm6
    movsldup	%xmm7, %xmm7
    blendps	$6, %xmm7, %xmm6
    paddd	%xmm5, %xmm6
    paddd	%xmm3, %xmm6
    movdqa	%xmm6, %xmm5
    movdqa	%xmm13, %xmm8
    pshufb	%xmm13, %xmm5
    movdqa	.LCPI21_3(%rip), %xmm13
    pshufb	%xmm13, %xmm2
    pxor	%xmm5, %xmm2
    pshufd	$147, %xmm9, %xmm9
    paddd	%xmm2, %xmm9
    pxor	%xmm9, %xmm3
    movdqa	%xmm3, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm3
    por	%xmm5, %xmm3
    shufps	$210, %xmm10, %xmm11
    movaps	%xmm11, %xmm5
    shufps	$39, %xmm11, %xmm5
    paddd	%xmm5, %xmm6
    paddd	%xmm3, %xmm6
    pshufd	$147, %xmm6, %xmm7
    movdqa	.LCPI21_2(%rip), %xmm10
    pshufb	%xmm10, %xmm6
    pshufb	%xmm10, %xmm2
    pxor	%xmm6, %xmm2
    paddd	%xmm2, %xmm9
    pxor	%xmm9, %xmm3
    movdqa	%xmm3, %xmm6
    psrld	$7, %xmm6
    pslld	$25, %xmm3
    por	%xmm6, %xmm3
    punpcklqdq	%xmm1, %xmm0
    pshufd	$104, %xmm0, %xmm0
    movdqa	%xmm0, %xmm6
    insertps	$224, %xmm12, %xmm6
    paddd	%xmm7, %xmm6
    paddd	%xmm3, %xmm6
    movdqa	%xmm6, %xmm7
    pshufb	%xmm8, %xmm7
    pshufb	%xmm13, %xmm2
    pxor	%xmm7, %xmm2
    pshufd	$57, %xmm9, %xmm9
    paddd	%xmm2, %xmm9
    pxor	%xmm9, %xmm3
    movdqa	%xmm3, %xmm7
    psrld	$12, %xmm7
    pslld	$20, %xmm3
    por	%xmm7, %xmm3
    punpckhdq	%xmm15, %xmm1
    punpckldq	%xmm1, %xmm4
    pshufd	$30, %xmm4, %xmm1
    paddd	%xmm1, %xmm6
    paddd	%xmm3, %xmm6
    pshufd	$57, %xmm6, %xmm4
    pshufb	%xmm10, %xmm6
    pshufb	%xmm10, %xmm2
    pxor	%xmm6, %xmm2
    paddd	%xmm2, %xmm9
    pxor	%xmm9, %xmm3
    movdqa	%xmm3, %xmm6
    psrld	$7, %xmm6
    pslld	$25, %xmm3
    por	%xmm6, %xmm3
    blendps	$3, %xmm11, %xmm14
    shufps	$198, %xmm14, %xmm14
    paddd	%xmm4, %xmm14
    paddd	%xmm3, %xmm14
    movdqa	%xmm14, %xmm4
    movdqa	%xmm8, %xmm15
    pshufb	%xmm8, %xmm4
    pshufb	%xmm13, %xmm2
    pxor	%xmm4, %xmm2
    pshufd	$147, %xmm9, %xmm4
    paddd	%xmm2, %xmm4
    pxor	%xmm4, %xmm3
    movdqa	%xmm3, %xmm6
    psrld	$12, %xmm6
    pslld	$20, %xmm3
    por	%xmm6, %xmm3
    movaps	-128(%rsp), %xmm7
    shufps	$231, %xmm7, %xmm7
    movaps	-64(%rsp), %xmm8
    movaps	%xmm8, %xmm6
    shufps	$227, %xmm8, %xmm6
    unpcklps	%xmm6, %xmm7
    movaps	%xmm7, -128(%rsp)
    paddd	%xmm7, %xmm14
    paddd	%xmm3, %xmm14
    pshufd	$147, %xmm14, %xmm6
    pshufb	%xmm10, %xmm14
    pshufb	%xmm10, %xmm2
    pxor	%xmm14, %xmm2
    paddd	%xmm2, %xmm4
    pxor	%xmm4, %xmm3
    movdqa	%xmm3, %xmm7
    psrld	$7, %xmm7
    pslld	$25, %xmm3
    por	%xmm7, %xmm3
    punpcklqdq	%xmm5, %xmm1
    pshufd	$104, %xmm1, %xmm14
    movdqa	%xmm14, %xmm5
    movaps	-112(%rsp), %xmm9
    insertps	$96, %xmm9, %xmm5
    paddd	%xmm6, %xmm5
    paddd	%xmm3, %xmm5
    movdqa	%xmm5, %xmm1
    pshufb	%xmm15, %xmm1
    pshufb	%xmm13, %xmm2
    pxor	%xmm1, %xmm2
    pshufd	$57, %xmm4, %xmm1
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$12, %xmm4
    pslld	$20, %xmm3
    por	%xmm4, %xmm3
    movaps	-48(%rsp), %xmm7
    movaps	%xmm7, %xmm4
    shufps	$75, %xmm4, %xmm4
    unpcklps	%xmm4, %xmm0
    shufps	$30, %xmm0, %xmm0
    paddd	%xmm0, %xmm5
    paddd	%xmm3, %xmm5
    pshufd	$57, %xmm5, %xmm6
    pshufb	%xmm10, %xmm5
    pshufb	%xmm10, %xmm2
    pxor	%xmm5, %xmm2
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm3
    por	%xmm4, %xmm3
    movaps	%xmm8, %xmm5
    shufps	$15, %xmm8, %xmm5
    movaps	%xmm8, %xmm4
    movaps	-96(%rsp), %xmm12
    shufps	$229, %xmm12, %xmm4
    blendps	$6, %xmm5, %xmm4
    paddd	%xmm6, %xmm4
    paddd	%xmm3, %xmm4
    movdqa	%xmm4, %xmm5
    pshufb	%xmm15, %xmm5
    movdqa	%xmm15, %xmm10
    pshufb	%xmm13, %xmm2
    pxor	%xmm5, %xmm2
    pshufd	$147, %xmm1, %xmm1
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm5
    psrld	$12, %xmm5
    pslld	$20, %xmm3
    por	%xmm5, %xmm3
    movaps	%xmm12, %xmm15
    shufps	$226, %xmm15, %xmm15
    movaps	%xmm7, %xmm5
    insertps	$76, %xmm9, %xmm5
    unpcklps	%xmm5, %xmm15
    paddd	%xmm15, %xmm4
    paddd	%xmm3, %xmm4
    pshufd	$147, %xmm4, %xmm6
    movdqa	.LCPI21_2(%rip), %xmm9
    pshufb	%xmm9, %xmm4
    pshufb	%xmm9, %xmm2
    pxor	%xmm4, %xmm2
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$7, %xmm4
    pslld	$25, %xmm3
    por	%xmm4, %xmm3
    punpcklqdq	-128(%rsp), %xmm0
    pshufd	$104, %xmm0, %xmm0
    movdqa	%xmm0, %xmm5
    insertps	$32, %xmm7, %xmm5
    paddd	%xmm6, %xmm5
    paddd	%xmm3, %xmm5
    movdqa	%xmm5, %xmm4
    pshufb	%xmm10, %xmm4
    pshufb	%xmm13, %xmm2
    pxor	%xmm4, %xmm2
    pshufd	$57, %xmm1, %xmm1
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$12, %xmm4
    pslld	$20, %xmm3
    por	%xmm4, %xmm3
    movaps	-80(%rsp), %xmm4
    insertps	$140, %xmm8, %xmm4
    punpckldq	%xmm4, %xmm14
    shufps	$30, %xmm14, %xmm14
    paddd	%xmm14, %xmm5
    paddd	%xmm3, %xmm5
    pshufd	$57, %xmm5, %xmm4
    pshufb	%xmm9, %xmm5
    pshufb	%xmm9, %xmm2
    pxor	%xmm5, %xmm2
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm5
    psrld	$7, %xmm5
    pslld	$25, %xmm3
    por	%xmm5, %xmm3
    insertps	$144, %xmm8, %xmm12
    movaps	%xmm7, %xmm5
    movaps	-112(%rsp), %xmm6
    insertps	$156, %xmm6, %xmm5
    shufps	$85, %xmm7, %xmm6
    shufps	$47, %xmm8, %xmm8
    blendps	$6, %xmm6, %xmm8
    paddd	%xmm4, %xmm8
    unpcklps	%xmm5, %xmm11
    pshufd	$147, %xmm1, %xmm1
    paddd	%xmm3, %xmm8
    paddd	%xmm8, %xmm11
    movdqa	.LCPI21_0(%rip), %xmm6
    pshufb	%xmm6, %xmm8
    pshufb	%xmm13, %xmm2
    pxor	%xmm8, %xmm2
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$12, %xmm4
    pslld	$20, %xmm3
    por	%xmm4, %xmm3
    paddd	%xmm3, %xmm11
    pshufd	$147, %xmm11, %xmm4
    pshufb	%xmm9, %xmm11
    pshufb	%xmm9, %xmm2
    pxor	%xmm11, %xmm2
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm5
    psrld	$7, %xmm5
    pslld	$25, %xmm3
    por	%xmm5, %xmm3
    punpcklqdq	%xmm15, %xmm14
    pshufd	$104, %xmm14, %xmm5
    pblendw	$48, %xmm7, %xmm5
    paddd	%xmm4, %xmm5
    punpckldq	%xmm12, %xmm0
    paddd	%xmm3, %xmm5
    shufps	$30, %xmm0, %xmm0
    paddd	%xmm5, %xmm0
    pshufb	%xmm6, %xmm5
    pshufb	%xmm13, %xmm2
    pshufd	$57, %xmm1, %xmm1
    pxor	%xmm5, %xmm2
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm4
    psrld	$12, %xmm4
    pslld	$20, %xmm3
    por	%xmm4, %xmm3
    paddd	%xmm3, %xmm0
    pshufd	$57, %xmm0, %xmm4
    pshufb	%xmm9, %xmm0
    pshufb	%xmm9, %xmm2
    pxor	%xmm0, %xmm2
    paddd	%xmm2, %xmm1
    pxor	%xmm1, %xmm3
    movdqa	%xmm3, %xmm0
    psrld	$7, %xmm0
    pslld	$25, %xmm3
    por	%xmm0, %xmm3
    pshufd	$147, %xmm1, %xmm0
    pxor	%xmm0, %xmm4
    movdqa	-16(%rsp), %xmm5
    pxor	%xmm0, %xmm5
    pshufd	$78, %xmm2, %xmm0
    pxor	%xmm0, %xmm3
    movdqa	-32(%rsp), %xmm1
    pxor	%xmm0, %xmm1
    movdqu	%xmm4, (%rdi)
    movdqu	%xmm3, 16(%rdi)
    movdqu	%xmm5, 32(%rdi)
    movdqu	%xmm1, 48(%rdi)
    popq	%rax
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end21:
    .size	_RNvNtCs20BMoXMH99Z_6blake35sse4112compress_xof, .Lfunc_end21-_RNvNtCs20BMoXMH99Z_6blake35sse4112compress_xof
    .cfi_endproc

    .section	.text._RNvMsf_Cs20BMoXMH99Z_6blake3NtB5_6Hasher14merge_cv_stack,"ax",@progbits
    .p2align	4
    .type	_RNvMsf_Cs20BMoXMH99Z_6blake3NtB5_6Hasher14merge_cv_stack,@function
_RNvMsf_Cs20BMoXMH99Z_6blake3NtB5_6Hasher14merge_cv_stack:
.Lfunc_begin22:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    andq	$-64, %rsp
    subq	$384, %rsp
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    subq	160(%rdi), %rsi
    movq	%rsi, %rax
    shrq	%rax
    movabsq	$6148914691236517205, %rcx
    andq	%rax, %rcx
    subq	%rcx, %rsi
    movabsq	$3689348814741910323, %rax
    movq	%rsi, %rcx
    andq	%rax, %rcx
    shrq	$2, %rsi
    andq	%rax, %rsi
    addq	%rcx, %rsi
    movq	%rsi, %rax
    shrq	$4, %rax
    addq	%rsi, %rax
    movabsq	$1085102592571150095, %rcx
    andq	%rax, %rcx
    movabsq	$72340172838076673, %rdx
    imulq	%rcx, %rdx
    shrq	$56, %rdx
    movl	168(%rdi), %r14d
    movq	%rdx, 56(%rsp)
    cmpq	%r14, %rdx
    jae	.LBB22_10
    movq	%rdi, %rbx
    leaq	172(%rdi), %r15
    movzbl	106(%rdi), %eax
    movzbl	107(%rdi), %ecx
    movb	%cl, 38(%rsp)
    movzbl	%cl, %ecx
    orb	$4, %al
    movq	%rcx, 48(%rsp)
    addl	$-2, %ecx
    movl	%ecx, 44(%rsp)
    movb	%al, 39(%rsp)
    movzbl	%al, %eax
    movl	%eax, 40(%rsp)
    .p2align	4
.LBB22_2:
    leaq	-1(%r14), %rax
    movl	%eax, 168(%rbx)
    movq	%rax, %rcx
    shlq	$5, %rcx
    movups	(%r15,%rcx), %xmm0
    movups	16(%r15,%rcx), %xmm1
    movaps	%xmm1, 176(%rsp)
    movaps	%xmm0, 160(%rsp)
    testq	%rax, %rax
    je	.LBB22_11
    leaq	-2(%r14), %r12
    movl	%r12d, 168(%rbx)
    movq	%r12, %r13
    shlq	$5, %r13
    movups	(%r15,%r13), %xmm0
    movups	16(%r15,%r13), %xmm1
    movaps	%xmm1, 80(%rsp)
    movaps	%xmm0, 64(%rsp)
    movaps	160(%rsp), %xmm0
    movaps	176(%rsp), %xmm1
    leaq	96(%rsp), %rax
    movaps	%xmm1, 16(%rax)
    movaps	%xmm0, (%rax)
    leaq	128(%rbx), %rax
    movaps	(%rax), %xmm0
    movaps	16(%rax), %xmm1
    leaq	256(%rsp), %rcx
    movaps	%xmm0, (%rcx)
    movaps	%xmm1, 16(%rcx)
    movaps	64(%rsp), %xmm0
    movaps	%xmm0, 192(%rsp)
    movaps	80(%rsp), %xmm0
    movaps	96(%rsp), %xmm1
    movaps	112(%rsp), %xmm2
    movaps	%xmm2, 240(%rsp)
    movaps	%xmm0, 208(%rsp)
    movaps	%xmm1, 224(%rsp)
    movb	$64, 296(%rsp)
    movq	$0, 288(%rsp)
    movzbl	39(%rsp), %ecx
    movb	%cl, 297(%rsp)
    movzbl	38(%rsp), %ecx
    movb	%cl, 298(%rsp)
    movaps	(%rax), %xmm0
    movaps	16(%rax), %xmm1
    movaps	%xmm1, 80(%rsp)
    movaps	%xmm0, 64(%rsp)
    cmpl	$2, 44(%rsp)
    jae	.LBB22_4
    leaq	64(%rsp), %rdi
    leaq	192(%rsp), %rsi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	40(%rsp), %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake35sse4117compress_in_place
    jmp	.LBB22_8
    .p2align	4
.LBB22_4:
    cmpl	$0, 48(%rsp)
    jne	.LBB22_6
    leaq	64(%rsp), %rdi
    leaq	192(%rsp), %rsi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	40(%rsp), %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake38portable17compress_in_place
    jmp	.LBB22_8
    .p2align	4
.LBB22_6:
    leaq	64(%rsp), %rdi
    leaq	192(%rsp), %rsi
    movl	$64, %edx
    xorl	%ecx, %ecx
    movl	40(%rsp), %r8d
    callq	_RNvNtCs20BMoXMH99Z_6blake34sse217compress_in_place
.LBB22_8:
    cmpq	$57, %r14
    jae	.LBB22_12
    addq	%r15, %r13
    movaps	64(%rsp), %xmm0
    movaps	80(%rsp), %xmm1
    movups	%xmm0, (%r13)
    movups	%xmm1, 16(%r13)
    leal	1(%r12), %r14d
    movl	%r14d, 168(%rbx)
    cmpl	%r14d, 56(%rsp)
    jb	.LBB22_2
.LBB22_10:
    leaq	-40(%rbp), %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    .cfi_def_cfa %rsp, 8
    retq
.LBB22_11:
    .cfi_def_cfa %rbp, 16
    callq	_RNvNtCs8uuN1nrGffB_4core6option13unwrap_failed
.LBB22_12:
    callq	_RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed
.Lfunc_end22:
    .size	_RNvMsf_Cs20BMoXMH99Z_6blake3NtB5_6Hasher14merge_cv_stack, .Lfunc_end22-_RNvMsf_Cs20BMoXMH99Z_6blake3NtB5_6Hasher14merge_cv_stack
    .cfi_endproc

    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking19assert_failed_inner,"ax",@progbits
    .type	_RNvNtCs8uuN1nrGffB_4core9panicking19assert_failed_inner,@function
_RNvNtCs8uuN1nrGffB_4core9panicking19assert_failed_inner:
.Lfunc_begin23:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
.Ltmp0:
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
.Ltmp1:
.Lfunc_end23:
    .size	_RNvNtCs8uuN1nrGffB_4core9panicking19assert_failed_inner, .Lfunc_end23-_RNvNtCs8uuN1nrGffB_4core9panicking19assert_failed_inner
    .cfi_endproc

    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt,@function
_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt:
.Lfunc_begin24:
    .cfi_startproc
    #APP

    ud2

    #NO_APP
    ud2
.Ltmp2:
.Lfunc_end24:
    .size	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt, .Lfunc_end24-_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
    .cfi_endproc

    .section	.text.unlikely._RINvNtCs8uuN1nrGffB_4core9panicking13assert_failedyyEB4_,"ax",@progbits
    .type	_RINvNtCs8uuN1nrGffB_4core9panicking13assert_failedyyEB4_,@function
_RINvNtCs8uuN1nrGffB_4core9panicking13assert_failedyyEB4_:
.Lfunc_begin25:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
.Ltmp3:
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking19assert_failed_inner
.Ltmp4:
.Lfunc_end25:
    .size	_RINvNtCs8uuN1nrGffB_4core9panicking13assert_failedyyEB4_, .Lfunc_end25-_RINvNtCs8uuN1nrGffB_4core9panicking13assert_failedyyEB4_
    .cfi_endproc

    .section	.text.unlikely._RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail,"ax",@progbits
    .p2align	4
    .type	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail,@function
_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail:
.Lfunc_begin26:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
.Ltmp5:
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
.Ltmp6:
.Lfunc_end26:
    .size	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail, .Lfunc_end26-_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
    .cfi_endproc

    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check,"ax",@progbits
    .type	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check,@function
_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check:
.Lfunc_begin27:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
.Ltmp7:
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
.Ltmp8:
.Lfunc_end27:
    .size	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check, .Lfunc_end27-_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check
    .cfi_endproc

    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core6option13unwrap_failed,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs8uuN1nrGffB_4core6option13unwrap_failed,@function
_RNvNtCs8uuN1nrGffB_4core6option13unwrap_failed:
.Lfunc_begin28:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
.Ltmp9:
    callq	_RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed
.Ltmp10:
.Lfunc_end28:
    .size	_RNvNtCs8uuN1nrGffB_4core6option13unwrap_failed, .Lfunc_end28-_RNvNtCs8uuN1nrGffB_4core6option13unwrap_failed
    .cfi_endproc

    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed,@function
_RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed:
.Lfunc_begin29:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
.Ltmp11:
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
.Ltmp12:
.Lfunc_end29:
    .size	_RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed, .Lfunc_end29-_RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed
    .cfi_endproc

    .section	.text.unlikely._RNvNvNtCs8uuN1nrGffB_4core5slice20copy_from_slice_impl17len_mismatch_fail,"ax",@progbits
    .p2align	4
    .type	_RNvNvNtCs8uuN1nrGffB_4core5slice20copy_from_slice_impl17len_mismatch_fail,@function
_RNvNvNtCs8uuN1nrGffB_4core5slice20copy_from_slice_impl17len_mismatch_fail:
.Lfunc_begin30:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
.Ltmp13:
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
.Ltmp14:
.Lfunc_end30:
    .size	_RNvNvNtCs8uuN1nrGffB_4core5slice20copy_from_slice_impl17len_mismatch_fail, .Lfunc_end30-_RNvNvNtCs8uuN1nrGffB_4core5slice20copy_from_slice_impl17len_mismatch_fail
    .cfi_endproc

    .type	.Lanon.84a8b36a19b57ca034c37106ddfd02a6.21,@object
    .section	.rodata.cst32,"aM",@progbits,32
    .p2align	2, 0x0
.Lanon.84a8b36a19b57ca034c37106ddfd02a6.21:
    .ascii	"g\346\tj\205\256g\273r\363n<:\365O\245\177R\016Q\214h\005\233\253\331\203\037\031\315\340["
    .size	.Lanon.84a8b36a19b57ca034c37106ddfd02a6.21, 32

    .type	_RNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx27STORAGE.0,@object
    .section	.data._RNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx27STORAGE.0,"aw",@progbits
_RNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx27STORAGE.0:
    .byte	255
    .size	_RNvNtNvNtCs20BMoXMH99Z_6blake38platform13avx2_detected8has_avx27STORAGE.0, 1

    .type	_RNvNtNvNtCs20BMoXMH99Z_6blake38platform14sse41_detected9has_sse417STORAGE.0,@object
    .section	.data._RNvNtNvNtCs20BMoXMH99Z_6blake38platform14sse41_detected9has_sse417STORAGE.0,"aw",@progbits
_RNvNtNvNtCs20BMoXMH99Z_6blake38platform14sse41_detected9has_sse417STORAGE.0:
    .byte	255
    .size	_RNvNtNvNtCs20BMoXMH99Z_6blake38platform14sse41_detected9has_sse417STORAGE.0, 1

    .type	.Lswitch.table._RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_,@object
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0
.Lswitch.table._RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_:
    .short	1024
    .short	4096
    .short	4096
    .short	8192
    .size	.Lswitch.table._RINvCs20BMoXMH99Z_6blake321compress_subtree_wideNtNtB2_4join10SerialJoinEB2_, 8

    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking19assert_failed_inner,"ax",@progbits
.Lsec_end0:
    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt,"ax",@progbits
.Lsec_end1:
    .section	.text.unlikely._RINvNtCs8uuN1nrGffB_4core9panicking13assert_failedyyEB4_,"ax",@progbits
.Lsec_end2:
    .section	.text.unlikely._RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail,"ax",@progbits
.Lsec_end3:
    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check,"ax",@progbits
.Lsec_end4:
    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core6option13unwrap_failed,"ax",@progbits
.Lsec_end5:
    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core6result13unwrap_failed,"ax",@progbits
.Lsec_end6:
    .section	.text.unlikely._RNvNvNtCs8uuN1nrGffB_4core5slice20copy_from_slice_impl17len_mismatch_fail,"ax",@progbits
.Lsec_end7:
    .ident	"rustc version 1.100.0 (0ef1bc386 2026-11-09)"
    .section	".note.GNU-stack","",@progbits

# SysV memcpy. The ABI guarantees the direction flag is clear.
.section .text.asmr_memcpy,"ax",@progbits
.type asmr_private_memcpy,@function
asmr_private_memcpy:
    movq %rdi, %rax
    movq %rdx, %rcx
    rep movsb
    ret
.size asmr_private_memcpy, .-asmr_private_memcpy

# SysV memset. The ABI guarantees the direction flag is clear.
.section .text.asmr_memset,"ax",@progbits
.type asmr_private_memset,@function
asmr_private_memset:
    movq %rdi, %r8
    movl %esi, %eax
    movq %rdx, %rcx
    rep stosb
    movq %r8, %rax
    ret
.size asmr_private_memset, .-asmr_private_memset
