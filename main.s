	.arch armv8.2-a+crypto+crc+dotprod+fp16fml
	.file	"main.cc"
	.text
	.section	.text._ZNKSt5ctypeIcE8do_widenEc,"axG",@progbits,_ZNKSt5ctypeIcE8do_widenEc,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZNKSt5ctypeIcE8do_widenEc
	.type	_ZNKSt5ctypeIcE8do_widenEc, %function
_ZNKSt5ctypeIcE8do_widenEc:
.LFB1709:
	.cfi_startproc
	mov	w0, w1
	ret
	.cfi_endproc
.LFE1709:
	.size	_ZNKSt5ctypeIcE8do_widenEc, .-_ZNKSt5ctypeIcE8do_widenEc
	.text
	.align	2
	.p2align 4,,11
	.type	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0, %function
_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0:
.LFB8183:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	mov	x19, x0
	ldr	x0, [x0]
	ldr	x0, [x0, -24]
	add	x0, x19, x0
	ldr	x20, [x0, 240]
	cbz	x20, .L9
	ldrb	w0, [x20, 56]
	cbz	w0, .L5
	ldrb	w1, [x20, 67]
.L6:
	mov	x0, x19
	bl	_ZNSo3putEc
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	b	_ZNSo5flushEv
.L5:
	.cfi_restore_state
	mov	x0, x20
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv
	ldr	x1, [x20]
	adrp	x0, _ZNKSt5ctypeIcE8do_widenEc
	add	x0, x0, :lo12:_ZNKSt5ctypeIcE8do_widenEc
	ldr	x2, [x1, 48]
	cmp	x2, x0
	bne	.L10
	mov	w1, 10
	b	.L6
.L10:
	mov	w1, 10
	mov	x0, x20
	blr	x2
	and	w1, w0, 255
	b	.L6
.L9:
	bl	_ZSt16__throw_bad_castv
	.cfi_endproc
.LFE8183:
	.size	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0, .-_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
	.align	2
	.p2align 4,,11
	.global	_Z15generate_matrixi
	.type	_Z15generate_matrixi, %function
_Z15generate_matrixi:
.LFB7420:
	.cfi_startproc
	stp	x29, x30, [sp, -128]!
	.cfi_def_cfa_offset 128
	.cfi_offset 29, -128
	.cfi_offset 30, -120
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -112
	.cfi_offset 20, -104
	mul	w20, w0, w0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -96
	.cfi_offset 22, -88
	mov	w21, w0
	mov	x22, x8
	stp	xzr, xzr, [x8]
	str	xzr, [x8, 16]
	cbz	w20, .L12
	sbfiz	x20, x20, 2, 32
	mov	x0, x20
	bl	_Znwm
	add	x19, x0, x20
	str	x0, [x22]
	str	x19, [x22, 16]
	mov	x2, x20
	mov	w1, 0
	bl	memset
.L20:
	str	x19, [x22, 8]
	mov	w0, 0
	bl	srand
	cmp	w21, 0
	ble	.L11
	ldr	x3, [x22]
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -72
	.cfi_offset 23, -80
	sxtw	x20, w21
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -56
	.cfi_offset 25, -64
	mov	x25, 0
	add	x0, x20, 1
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -40
	.cfi_offset 27, -48
	mov	w4, 0
	mov	w24, 34079
	str	d8, [sp, 96]
	.cfi_offset 72, -32
	fmov	s8, 1.0e+0
	add	w26, w4, 1
	str	x0, [sp, 120]
	str	s8, [x3, x25, lsl 2]
	sub	w27, w21, #1
	lsl	x2, x25, 2
	movk	w24, 0x51eb, lsl 16
	mov	w23, 100
	cmp	w21, w26
	beq	.L14
	.p2align 3,,7
.L26:
	sub	w19, w27, w26
	add	x0, x25, 2
	add	x19, x19, x0
	add	x28, x2, 4
	lsl	x19, x19, 2
	.p2align 3,,7
.L15:
	bl	rand
	smull	x1, w0, w24
	ldr	x3, [x22]
	asr	x1, x1, 37
	sub	w1, w1, w0, asr 31
	msub	w0, w1, w23, w0
	add	w0, w0, 1
	scvtf	s0, w0
	str	s0, [x3, x28]
	add	x28, x28, 4
	cmp	x28, x19
	bne	.L15
	ldr	x0, [sp, 120]
	mov	w4, w26
	add	w26, w4, 1
	add	x25, x25, x0
	lsl	x2, x25, 2
	str	s8, [x3, x25, lsl 2]
	cmp	w21, w26
	bne	.L26
.L14:
	add	x8, x20, x27, uxtw
	uxtw	x5, w21
	lsl	x6, x20, 2
	mov	x1, 0
	add	x8, x3, x8, lsl 2
	neg	x5, x5, lsl 2
	add	x8, x8, 4
	mov	w7, 0
	.p2align 3,,7
.L18:
	cmp	w7, w4
	add	w7, w7, 1
	beq	.L25
	add	x9, x1, x20
	neg	x2, x20
	add	x1, x8, x1, lsl 2
	mov	w3, w7
	.p2align 3,,7
.L19:
	add	x0, x5, x1
	.p2align 3,,7
.L17:
	ldr	s1, [x0, x2, lsl 2]
	ldr	s0, [x0]
	fadd	s0, s0, s1
	str	s0, [x0], 4
	cmp	x1, x0
	bne	.L17
	sub	x2, x2, x20
	add	x1, x1, x6
	add	w0, w3, 1
	cmp	w3, w4
	beq	.L21
	mov	w3, w0
	b	.L19
.L25:
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
	ldr	d8, [sp, 96]
	.cfi_restore 72
.L11:
	mov	x0, x22
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 128
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L21:
	.cfi_def_cfa_offset 128
	.cfi_offset 19, -112
	.cfi_offset 20, -104
	.cfi_offset 21, -96
	.cfi_offset 22, -88
	.cfi_offset 23, -80
	.cfi_offset 24, -72
	.cfi_offset 25, -64
	.cfi_offset 26, -56
	.cfi_offset 27, -48
	.cfi_offset 28, -40
	.cfi_offset 29, -128
	.cfi_offset 30, -120
	.cfi_offset 72, -32
	mov	x1, x9
	b	.L18
.L12:
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 72
	mov	x19, 0
	str	xzr, [x8]
	str	xzr, [x8, 16]
	b	.L20
	.cfi_endproc
.LFE7420:
	.size	_Z15generate_matrixi, .-_Z15generate_matrixi
	.align	2
	.p2align 4,,11
	.global	_Z15gaussian_serialRSt6vectorIfSaIfEEi
	.type	_Z15gaussian_serialRSt6vectorIfSaIfEEi, %function
_Z15gaussian_serialRSt6vectorIfSaIfEEi:
.LFB7430:
	.cfi_startproc
	mov	w2, w1
	cmp	w1, 0
	ble	.L27
	ldr	x12, [x0]
	sxtw	x10, w1
	add	x10, x10, 1
	sub	w11, w1, #1
	mov	x9, x12
	mov	x7, 1
	lsl	x10, x10, 2
	mov	x5, x12
	sub	x8, x10, #4
	mov	w4, w7
	mov	x6, 0
	fmov	s3, 1.0e+0
	ldr	s1, [x9]
	cmp	x6, x11
	beq	.L29
	.p2align 3,,7
.L37:
	mov	x0, x7
	mov	x3, x5
	.p2align 3,,7
.L31:
	ldr	s0, [x5, x0, lsl 2]
	fdiv	s0, s0, s1
	str	s0, [x5, x0, lsl 2]
	add	x0, x0, 1
	cmp	w2, w0
	bgt	.L31
	add	x5, x5, x8
	str	s3, [x9]
	mov	x1, x5
	.p2align 3,,7
.L33:
	mov	x0, x7
	ldr	s2, [x1, x6, lsl 2]
	.p2align 3,,7
.L32:
	ldr	s1, [x3, x0, lsl 2]
	ldr	s0, [x1, x0, lsl 2]
	fmsub	s0, s1, s2, s0
	str	s0, [x1, x0, lsl 2]
	add	x0, x0, 1
	cmp	w2, w0
	bgt	.L32
	add	w4, w4, 1
	str	wzr, [x1, x6, lsl 2]
	add	x1, x1, x8
	cmp	w2, w4
	bne	.L33
	add	x9, x9, x10
	add	x7, x7, 1
	add	x6, x6, 1
	mov	w4, w7
	ldr	s1, [x9]
	cmp	x6, x11
	bne	.L37
.L29:
	mul	x10, x10, x6
	fmov	s0, 1.0e+0
	str	s0, [x12, x10]
.L27:
	ret
	.cfi_endproc
.LFE7430:
	.size	_Z15gaussian_serialRSt6vectorIfSaIfEEi, .-_Z15gaussian_serialRSt6vectorIfSaIfEEi
	.align	2
	.p2align 4,,11
	.global	_Z22gaussian_neon_div_onlyRSt6vectorIfSaIfEEi
	.type	_Z22gaussian_neon_div_onlyRSt6vectorIfSaIfEEi, %function
_Z22gaussian_neon_div_onlyRSt6vectorIfSaIfEEi:
.LFB7431:
	.cfi_startproc
	mov	w2, w1
	mov	x9, x0
	cmp	w1, 0
	ble	.L38
	sxtw	x16, w1
	sbfiz	x8, x1, 2, 32
	ldr	x4, [x0]
	add	x16, x16, 1
	sub	w15, w1, #5
	sub	w17, w1, #1
	mov	x10, 0
	mov	x11, 0
	mov	x7, 1
	mov	x6, 0
	fmov	s3, 1.0e+0
	.p2align 3,,7
.L49:
	ldr	s2, [x4, x10, lsl 2]
	lsl	x12, x10, 2
	add	w0, w6, 4
	add	x14, x4, x12
	mov	w13, w6
	mov	w5, w7
	dup	v1.4s, v2.s[0]
	cmp	w2, w0
	ble	.L50
	lsr	w3, w15, 2
	add	x1, x10, 5
	add	x0, x12, 4
	add	x1, x1, x3, uxtw 2
	lsl	x1, x1, 2
	.p2align 3,,7
.L41:
	ldr	q0, [x4, x0]
	fdiv	v0.4s, v0.4s, v1.4s
	str	q0, [x4, x0]
	add	x0, x0, 16
	ldr	x4, [x9]
	cmp	x0, x1
	bne	.L41
	add	w13, w13, 5
	add	x14, x4, x12
	add	w1, w13, w3, lsl 2
.L40:
	sxtw	x0, w1
	add	x3, x4, x11
	cmp	w2, w1
	ble	.L45
.L46:
	ldr	s0, [x3, x0, lsl 2]
	fdiv	s0, s0, s2
	str	s0, [x3, x0, lsl 2]
	add	x0, x0, 1
	cmp	w2, w0
	bgt	.L46
.L45:
	str	s3, [x14]
	cmp	x6, x17
	beq	.L38
	add	x12, x11, x8
	add	x3, x4, x11
	add	x1, x4, x12
	.p2align 3,,7
.L48:
	mov	x0, x7
	ldr	s2, [x1, x6, lsl 2]
	.p2align 3,,7
.L47:
	ldr	s1, [x3, x0, lsl 2]
	ldr	s0, [x1, x0, lsl 2]
	fmsub	s0, s1, s2, s0
	str	s0, [x1, x0, lsl 2]
	add	x0, x0, 1
	cmp	w2, w0
	bgt	.L47
	add	w5, w5, 1
	str	wzr, [x1, x6, lsl 2]
	add	x1, x1, x8
	cmp	w2, w5
	bne	.L48
	add	x6, x6, 1
	add	x7, x7, 1
	sub	w15, w15, #1
	add	x10, x10, x16
	mov	x11, x12
	b	.L49
.L38:
	ret
.L50:
	mov	w1, w7
	b	.L40
	.cfi_endproc
.LFE7431:
	.size	_Z22gaussian_neon_div_onlyRSt6vectorIfSaIfEEi, .-_Z22gaussian_neon_div_onlyRSt6vectorIfSaIfEEi
	.align	2
	.p2align 4,,11
	.global	_Z23gaussian_neon_elim_onlyRSt6vectorIfSaIfEEi
	.type	_Z23gaussian_neon_elim_onlyRSt6vectorIfSaIfEEi, %function
_Z23gaussian_neon_elim_onlyRSt6vectorIfSaIfEEi:
.LFB7432:
	.cfi_startproc
	cmp	w1, 0
	ble	.L71
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	sxtw	x12, w1
	mov	w6, w1
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	sub	w19, w1, #5
	mov	x30, 0
	ldr	x1, [x0]
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	add	x26, x12, 1
	stp	x21, x22, [sp, 32]
	mov	x14, 4
	lsl	x25, x26, 2
	stp	x23, x24, [sp, 48]
	mov	x18, 1
	mov	x5, x0
	str	x27, [sp, 80]
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 27, -16
	mov	x20, x12
	sub	x15, x25, #4
	neg	x17, x12, lsl 2
	mov	x23, x12
	mov	w13, w14
	add	x2, x1, x30
	mov	w24, w18
	mov	x22, 0
	mov	x16, 0
	mov	w21, 5
	fmov	s4, 1.0e+0
	ldr	s1, [x1, x30]
	cmp	w6, w18
	ble	.L57
	.p2align 3,,7
.L74:
	mov	x0, x18
	add	x27, x1, x16
	.p2align 3,,7
.L59:
	ldr	s0, [x27, x0, lsl 2]
	fdiv	s0, s0, s1
	str	s0, [x27, x0, lsl 2]
	add	x0, x0, 1
	cmp	w6, w0
	bgt	.L59
	sub	x4, x22, x20
	and	x11, x19, 4294967292
	and	w10, w19, -4
	add	x11, x11, 5
	lsl	x4, x4, 2
	add	w10, w10, w21
	lsl	x8, x20, 2
	mov	x7, x23
	mov	w9, w24
	str	s4, [x2]
	.p2align 3,,7
.L65:
	ldr	s3, [x1, x7, lsl 2]
	lsl	x27, x7, 2
	add	x3, x1, x27
	dup	v2.4s, v3.s[0]
	cmp	w6, w13
	ble	.L67
	add	x3, x11, x7
	add	x0, x8, x14
	lsl	x3, x3, 2
	.p2align 3,,7
.L61:
	add	x2, x4, x0
	ldr	q0, [x1, x0]
	ldr	q1, [x1, x2]
	fmls	v0.4s, v1.4s, v2.4s
	str	q0, [x1, x0]
	add	x0, x0, 16
	ldr	x1, [x5]
	cmp	x3, x0
	bne	.L61
	add	x3, x1, x27
	sxtw	x0, w10
	cmp	w6, w10
	ble	.L62
.L60:
	add	x27, x1, x16
	add	x2, x1, x8
.L64:
	ldr	s1, [x27, x0, lsl 2]
	ldr	s0, [x2, x0, lsl 2]
	fmsub	s0, s1, s3, s0
	str	s0, [x2, x0, lsl 2]
	add	x0, x0, 1
	cmp	w6, w0
	bgt	.L64
.L62:
	add	w9, w9, 1
	str	wzr, [x3]
	add	x8, x8, x15
	add	x4, x4, x17
	add	x7, x7, x12
	cmp	w6, w9
	bne	.L65
	add	x30, x30, x25
	add	x18, x18, 1
	sub	w19, w19, #1
	add	w21, w21, 1
	add	x16, x16, x15
	add	x23, x23, x26
	add	w13, w13, 1
	add	x22, x22, x12
	add	x20, x20, x12
	add	x14, x14, 4
	add	x2, x1, x30
	mov	w24, w18
	ldr	s1, [x1, x30]
	cmp	w6, w18
	bgt	.L74
.L57:
	fmov	s0, 1.0e+0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldr	x27, [sp, 80]
	str	s0, [x2]
	ldp	x29, x30, [sp], 96
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L67:
	.cfi_restore_state
	sxtw	x0, w24
	b	.L60
.L71:
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 27
	.cfi_restore 29
	.cfi_restore 30
	ret
	.cfi_endproc
.LFE7432:
	.size	_Z23gaussian_neon_elim_onlyRSt6vectorIfSaIfEEi, .-_Z23gaussian_neon_elim_onlyRSt6vectorIfSaIfEEi
	.align	2
	.p2align 4,,11
	.global	_Z18gaussian_neon_fullRSt6vectorIfSaIfEEi
	.type	_Z18gaussian_neon_fullRSt6vectorIfSaIfEEi, %function
_Z18gaussian_neon_fullRSt6vectorIfSaIfEEi:
.LFB7433:
	.cfi_startproc
	cmp	w1, 0
	ble	.L97
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	sxtw	x13, w1
	mov	w6, w1
	mov	x29, sp
	sub	w30, w1, #5
	sbfiz	x14, x1, 2, 32
	ldr	x1, [x0]
	mov	x18, 0
	lsl	x4, x18, 2
	mov	x15, 4
	mov	w12, w15
	stp	x19, x20, [sp, 16]
	ldr	s2, [x1, x18, lsl 2]
	stp	x21, x22, [sp, 32]
	.cfi_offset 19, -80
	.cfi_offset 20, -72
	.cfi_offset 21, -64
	.cfi_offset 22, -56
	mov	x19, 1
	mov	x5, x0
	stp	x23, x24, [sp, 48]
	neg	x16, x13, lsl 2
	mov	x21, x13
	stp	x25, x26, [sp, 64]
	.cfi_offset 23, -48
	.cfi_offset 24, -40
	.cfi_offset 25, -32
	.cfi_offset 26, -24
	mov	x23, x13
	add	x25, x13, 1
	str	x27, [sp, 80]
	.cfi_offset 27, -16
	add	x3, x1, x4
	dup	v1.4s, v2.s[0]
	mov	w24, w19
	mov	x22, 0
	mov	x17, 0
	mov	w20, 5
	fmov	s4, 1.0e+0
	cmp	w6, w12
	ble	.L91
	.p2align 3,,7
.L101:
	lsr	w2, w30, 2
	add	x3, x18, 5
	add	x0, x4, 4
	add	x3, x3, x2, uxtw 2
	lsl	x3, x3, 2
	.p2align 3,,7
.L78:
	ldr	q0, [x1, x0]
	fdiv	v0.4s, v0.4s, v1.4s
	str	q0, [x1, x0]
	add	x0, x0, 16
	ldr	x1, [x5]
	cmp	x0, x3
	bne	.L78
	add	w0, w20, w2, lsl 2
	add	x3, x1, x4
.L77:
	cmp	w6, w0
	ble	.L82
	sxtw	x0, w0
	add	x2, x1, x22, lsl 2
.L83:
	ldr	s0, [x2, x0, lsl 2]
	fdiv	s0, s0, s2
	str	s0, [x2, x0, lsl 2]
	add	x0, x0, 1
	cmp	w6, w0
	bgt	.L83
.L82:
	str	s4, [x3]
	cmp	w6, w19
	ble	.L100
	sub	x4, x22, x21
	and	x11, x30, 4294967292
	and	w10, w30, -4
	add	x11, x11, 5
	lsl	x4, x4, 2
	add	w10, w10, w20
	lsl	x8, x21, 2
	mov	x7, x23
	mov	w9, w24
	.p2align 3,,7
.L89:
	ldr	s3, [x1, x7, lsl 2]
	lsl	x26, x7, 2
	add	x27, x1, x26
	dup	v2.4s, v3.s[0]
	cmp	w6, w12
	ble	.L92
	add	x3, x11, x7
	add	x0, x8, x15
	lsl	x3, x3, 2
	.p2align 3,,7
.L85:
	add	x2, x4, x0
	ldr	q0, [x1, x0]
	ldr	q1, [x1, x2]
	fmls	v0.4s, v1.4s, v2.4s
	str	q0, [x1, x0]
	add	x0, x0, 16
	ldr	x1, [x5]
	cmp	x3, x0
	bne	.L85
	add	x27, x1, x26
	sxtw	x0, w10
	cmp	w6, w10
	ble	.L86
.L84:
	add	x2, x1, x8
	add	x3, x1, x17
.L88:
	ldr	s1, [x3, x0, lsl 2]
	ldr	s0, [x2, x0, lsl 2]
	fmsub	s0, s1, s3, s0
	str	s0, [x2, x0, lsl 2]
	add	x0, x0, 1
	cmp	w6, w0
	bgt	.L88
.L86:
	add	w9, w9, 1
	str	wzr, [x27]
	add	x8, x8, x14
	add	x4, x4, x16
	add	x7, x7, x13
	cmp	w6, w9
	bne	.L89
	add	x18, x18, x25
	add	x19, x19, 1
	add	w12, w12, 1
	sub	w30, w30, #1
	lsl	x4, x18, 2
	add	w20, w20, 1
	ldr	s2, [x1, x18, lsl 2]
	add	x17, x17, x14
	add	x23, x23, x25
	add	x22, x22, x13
	add	x21, x21, x13
	add	x15, x15, 4
	dup	v1.4s, v2.s[0]
	add	x3, x1, x4
	mov	w24, w19
	cmp	w6, w12
	bgt	.L101
.L91:
	mov	w0, w19
	b	.L77
	.p2align 2,,3
.L92:
	sxtw	x0, w24
	b	.L84
.L100:
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldr	x27, [sp, 80]
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L97:
	ret
	.cfi_endproc
.LFE7433:
	.size	_Z18gaussian_neon_fullRSt6vectorIfSaIfEEi, .-_Z18gaussian_neon_fullRSt6vectorIfSaIfEEi
	.align	2
	.p2align 4,,11
	.global	_Z12check_resultRKSt6vectorIfSaIfEEi
	.type	_Z12check_resultRKSt6vectorIfSaIfEEi, %function
_Z12check_resultRKSt6vectorIfSaIfEEi:
.LFB7434:
	.cfi_startproc
	cmp	w1, 0
	ble	.L107
	sxtw	x8, w1
	mov	w2, 55050
	ldr	x6, [x0]
	add	x0, x8, 1
	movk	w2, 0x3c23, lsl 16
	mov	x4, 0
	lsl	x7, x0, 2
	mov	x5, x6
	add	x9, x6, 4
	fmov	s1, w2
	mov	w3, 0
	fmov	s2, 1.0e+0
.L106:
	ldr	s0, [x5]
	fabd	s0, s0, s2
	fcmpe	s0, s1
	bgt	.L109
	cbz	w3, .L104
	sub	w2, w3, #1
	add	x0, x6, x4, lsl 2
	add	x2, x2, x4
	add	x2, x9, x2, lsl 2
	.p2align 3,,7
.L105:
	ldr	s0, [x0]
	add	x0, x0, 4
	fabs	s0, s0
	fcmpe	s0, s1
	bgt	.L109
	cmp	x2, x0
	bne	.L105
.L104:
	add	w3, w3, 1
	add	x5, x5, x7
	add	x4, x4, x8
	cmp	w1, w3
	bne	.L106
.L107:
	mov	w0, 1
	ret
	.p2align 2,,3
.L109:
	mov	w0, 0
	ret
	.cfi_endproc
.LFE7434:
	.size	_Z12check_resultRKSt6vectorIfSaIfEEi, .-_Z12check_resultRKSt6vectorIfSaIfEEi
	.section	.text._ZNSt12_Vector_baseIfSaIfEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIfSaIfEED5Ev,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZNSt12_Vector_baseIfSaIfEED2Ev
	.type	_ZNSt12_Vector_baseIfSaIfEED2Ev, %function
_ZNSt12_Vector_baseIfSaIfEED2Ev:
.LFB7737:
	.cfi_startproc
	mov	x2, x0
	ldr	x0, [x0]
	cbz	x0, .L115
	ldr	x1, [x2, 16]
	sub	x1, x1, x0
	b	_ZdlPvm
	.p2align 2,,3
.L115:
	ret
	.cfi_endproc
.LFE7737:
	.size	_ZNSt12_Vector_baseIfSaIfEED2Ev, .-_ZNSt12_Vector_baseIfSaIfEED2Ev
	.weak	_ZNSt12_Vector_baseIfSaIfEED1Ev
	.set	_ZNSt12_Vector_baseIfSaIfEED1Ev,_ZNSt12_Vector_baseIfSaIfEED2Ev
	.section	.text._ZNSt12_Vector_baseIiSaIiEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIiSaIiEED5Ev,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZNSt12_Vector_baseIiSaIiEED2Ev
	.type	_ZNSt12_Vector_baseIiSaIiEED2Ev, %function
_ZNSt12_Vector_baseIiSaIiEED2Ev:
.LFB7924:
	.cfi_startproc
	mov	x2, x0
	ldr	x0, [x0]
	cbz	x0, .L117
	ldr	x1, [x2, 16]
	sub	x1, x1, x0
	b	_ZdlPvm
	.p2align 2,,3
.L117:
	ret
	.cfi_endproc
.LFE7924:
	.size	_ZNSt12_Vector_baseIiSaIiEED2Ev, .-_ZNSt12_Vector_baseIiSaIiEED2Ev
	.weak	_ZNSt12_Vector_baseIiSaIiEED1Ev
	.set	_ZNSt12_Vector_baseIiSaIiEED1Ev,_ZNSt12_Vector_baseIiSaIiEED2Ev
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC0:
	.string	"OK"
	.align	3
.LC1:
	.string	"ERROR"
	.align	3
.LC2:
	.string	"SIMD mode: ARM NEON, 4 floats per vector"
	.align	3
.LC4:
	.string	"n,serial_ms,neon_div_ms,neon_elim_ms,neon_full_ms,speedup_full,check"
	.align	3
.LC5:
	.string	","
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB7436:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA7436
	stp	x29, x30, [sp, -224]!
	.cfi_def_cfa_offset 224
	.cfi_offset 29, -224
	.cfi_offset 30, -216
	adrp	x1, .LC2
	add	x1, x1, :lo12:.LC2
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -208
	.cfi_offset 20, -200
	adrp	x19, _ZSt4cout
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -160
	.cfi_offset 26, -152
	add	x25, x19, :lo12:_ZSt4cout
	mov	x0, x25
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x27, x28, [sp, 80]
	stp	d8, d9, [sp, 96]
	stp	d10, d11, [sp, 112]
	stp	d12, d13, [sp, 128]
	.cfi_offset 21, -192
	.cfi_offset 22, -184
	.cfi_offset 23, -176
	.cfi_offset 24, -168
	.cfi_offset 27, -144
	.cfi_offset 28, -136
	.cfi_offset 72, -128
	.cfi_offset 73, -120
	.cfi_offset 74, -112
	.cfi_offset 75, -104
	.cfi_offset 76, -96
	.cfi_offset 77, -88
.LEHB0:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	bl	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
.LEHE0:
	mov	x0, 16
	stp	xzr, xzr, [sp, 152]
	str	xzr, [sp, 168]
.LEHB1:
	bl	_Znwm
.LEHE1:
	adrp	x1, .LC3
	add	x1, x1, :lo12:.LC3
	mov	x3, x0
	mov	w6, -261
	ldr	x0, [x19, #:lo12:_ZSt4cout]
	ldp	x4, x5, [x1]
	stp	x4, x5, [x3]
	adrp	x1, .LC4
	ldr	x2, [x0, -24]
	add	x4, x3, 16
	stp	x3, x4, [sp, 152]
	mov	x5, 3
	add	x2, x25, x2
	add	x1, x1, :lo12:.LC4
	mov	x0, x25
	str	x4, [sp, 168]
	ldr	w3, [x2, 24]
	str	x5, [x2, 8]
	and	w3, w3, w6
	orr	w3, w3, 4
	str	w3, [x2, 24]
.LEHB2:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	bl	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_.isra.0
.LEHE2:
	ldp	x22, x26, [sp, 152]
	cmp	x26, x22
	beq	.L145
	mov	x0, 145685290680320
	adrp	x20, .LC5
	movk	x0, 0x412e, lsl 48
	add	x20, x20, :lo12:.LC5
	fmov	d12, x0
	mov	x24, 9223372036854775804
	b	.L144
	.p2align 2,,3
.L185:
	ldrb	w1, [x21, 67]
.L142:
	mov	x0, x19
.LEHB3:
	bl	_ZNSo3putEc
	bl	_ZNSo5flushEv
.LEHE3:
	ldr	x0, [sp, 176]
	cbz	x0, .L143
	ldr	x1, [sp, 192]
	sub	x1, x1, x0
	bl	_ZdlPvm
.L143:
	add	x22, x22, 4
	cmp	x26, x22
	beq	.L145
.L144:
	ldr	w19, [x22]
	add	x8, sp, 176
	mov	w0, w19
.LEHB4:
	bl	_Z15generate_matrixi
.LEHE4:
	ldp	x1, x0, [sp, 176]
	stp	xzr, xzr, [sp, 200]
	str	xzr, [sp, 216]
	subs	x21, x0, x1
	beq	.L149
	cmp	x21, x24
	bhi	.L180
	mov	x0, x21
.LEHB5:
	bl	_Znwm
	mov	x3, x0
	ldp	x1, x0, [sp, 176]
	sub	x23, x0, x1
.L123:
	add	x21, x3, x21
	stp	x3, x3, [sp, 200]
	str	x21, [sp, 216]
	cmp	x0, x1
	beq	.L125
	mov	x0, x3
	mov	x2, x23
	bl	memmove
	mov	x3, x0
.L125:
	add	x3, x3, x23
	str	x3, [sp, 208]
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x23, x0
	mov	w1, w19
	add	x0, sp, 200
	bl	_Z15gaussian_serialRSt6vectorIfSaIfEEi
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x10, x0
	sub	x10, x10, x23
	mov	w1, w19
	add	x0, sp, 200
	bl	_Z12check_resultRKSt6vectorIfSaIfEEi
	scvtf	d9, x10
	and	w21, w0, 255
	ldr	x1, [sp, 200]
	fdiv	d9, d9, d12
	cbz	x1, .L126
	ldr	x2, [sp, 216]
	mov	x0, x1
	sub	x1, x2, x1
	bl	_ZdlPvm
.L126:
	ldp	x1, x0, [sp, 176]
	stp	xzr, xzr, [sp, 200]
	str	xzr, [sp, 216]
	subs	x23, x0, x1
	beq	.L150
	cmp	x23, x24
	bhi	.L181
	mov	x0, x23
	bl	_Znwm
	mov	x3, x0
	ldp	x1, x0, [sp, 176]
	sub	x27, x0, x1
.L127:
	add	x23, x3, x23
	stp	x3, x3, [sp, 200]
	str	x23, [sp, 216]
	cmp	x1, x0
	beq	.L129
	mov	x0, x3
	mov	x2, x27
	bl	memmove
	mov	x3, x0
.L129:
	add	x3, x3, x27
	str	x3, [sp, 208]
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x23, x0
	mov	w1, w19
	add	x0, sp, 200
	bl	_Z22gaussian_neon_div_onlyRSt6vectorIfSaIfEEi
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x10, x0
	sub	x10, x10, x23
	mov	w1, w19
	add	x0, sp, 200
	bl	_Z12check_resultRKSt6vectorIfSaIfEEi
	scvtf	d11, x10
	and	w21, w21, w0
	ldr	x1, [sp, 200]
	fdiv	d11, d11, d12
	cbz	x1, .L130
	ldr	x2, [sp, 216]
	mov	x0, x1
	sub	x1, x2, x1
	bl	_ZdlPvm
.L130:
	ldp	x1, x0, [sp, 176]
	stp	xzr, xzr, [sp, 200]
	str	xzr, [sp, 216]
	subs	x23, x0, x1
	beq	.L151
	cmp	x23, x24
	bhi	.L182
	mov	x0, x23
	bl	_Znwm
	mov	x3, x0
	ldp	x1, x0, [sp, 176]
	sub	x27, x0, x1
.L131:
	add	x23, x3, x23
	stp	x3, x3, [sp, 200]
	str	x23, [sp, 216]
	cmp	x0, x1
	beq	.L133
	mov	x0, x3
	mov	x2, x27
	bl	memmove
	mov	x3, x0
.L133:
	add	x3, x3, x27
	str	x3, [sp, 208]
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x27, x0
	mov	w1, w19
	add	x0, sp, 200
	bl	_Z23gaussian_neon_elim_onlyRSt6vectorIfSaIfEEi
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x10, x0
	sub	x10, x10, x27
	mov	w1, w19
	add	x0, sp, 200
	bl	_Z12check_resultRKSt6vectorIfSaIfEEi
	scvtf	d10, x10
	and	w23, w0, 255
	ldr	x1, [sp, 200]
	fdiv	d10, d10, d12
	cbz	x1, .L134
	ldr	x2, [sp, 216]
	mov	x0, x1
	sub	x1, x2, x1
	bl	_ZdlPvm
.L134:
	ldp	x1, x0, [sp, 176]
	stp	xzr, xzr, [sp, 200]
	str	xzr, [sp, 216]
	subs	x27, x0, x1
	beq	.L152
	cmp	x27, x24
	bhi	.L183
	mov	x0, x27
	bl	_Znwm
	mov	x3, x0
	ldp	x1, x0, [sp, 176]
	sub	x28, x0, x1
.L135:
	add	x27, x3, x27
	stp	x3, x3, [sp, 200]
	str	x27, [sp, 216]
	cmp	x1, x0
	beq	.L137
	mov	x0, x3
	mov	x2, x28
	bl	memmove
	mov	x3, x0
.L137:
	add	x3, x3, x28
	str	x3, [sp, 208]
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x27, x0
	mov	w1, w19
	add	x0, sp, 200
	bl	_Z18gaussian_neon_fullRSt6vectorIfSaIfEEi
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x10, x0
	sub	x10, x10, x27
	mov	w1, w19
	add	x0, sp, 200
	bl	_Z12check_resultRKSt6vectorIfSaIfEEi
	scvtf	d8, x10
	and	w23, w23, w0
	ldr	x1, [sp, 200]
	fdiv	d8, d8, d12
	cbz	x1, .L138
	ldr	x2, [sp, 216]
	mov	x0, x1
	sub	x1, x2, x1
	bl	_ZdlPvm
.L138:
	fdiv	d13, d9, d8
	mov	w1, w19
	mov	x0, x25
	bl	_ZNSolsEi
	mov	x19, x0
	mov	x1, x20
	mov	x2, 1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	fmov	d0, d9
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x19, x0
	mov	x1, x20
	mov	x2, 1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	fmov	d0, d11
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x19, x0
	mov	x1, x20
	mov	x2, 1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	fmov	d0, d10
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x19, x0
	mov	x1, x20
	mov	x2, 1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	fmov	d0, d8
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x19, x0
	mov	x1, x20
	mov	x2, 1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	fmov	d0, d13
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x19, x0
	mov	x1, x20
	mov	x2, 1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	cmp	w23, 0
	ccmp	w21, 0, 4, ne
	bne	.L153
	adrp	x1, .LC1
	add	x1, x1, :lo12:.LC1
	mov	x2, 5
.L139:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	ldr	x0, [x19]
	ldr	x0, [x0, -24]
	add	x0, x19, x0
	ldr	x21, [x0, 240]
	cbz	x21, .L184
	ldrb	w0, [x21, 56]
	cbnz	w0, .L185
	mov	x0, x21
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv
	ldr	x2, [x21]
	adrp	x0, _ZNKSt5ctypeIcE8do_widenEc
	add	x0, x0, :lo12:_ZNKSt5ctypeIcE8do_widenEc
	mov	w1, 10
	ldr	x2, [x2, 48]
	cmp	x2, x0
	beq	.L142
	mov	x0, x21
	blr	x2
	and	w1, w0, 255
	b	.L142
	.p2align 2,,3
.L149:
	mov	x23, 0
	mov	x3, 0
	b	.L123
	.p2align 2,,3
.L151:
	mov	x27, 0
	mov	x3, 0
	b	.L131
	.p2align 2,,3
.L150:
	mov	x27, 0
	mov	x3, 0
	b	.L127
	.p2align 2,,3
.L152:
	mov	x28, 0
	mov	x3, 0
	b	.L135
	.p2align 2,,3
.L145:
	add	x0, sp, 152
	bl	_ZNSt12_Vector_baseIiSaIiEED2Ev
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	d8, d9, [sp, 96]
	ldp	d10, d11, [sp, 112]
	ldp	d12, d13, [sp, 128]
	ldp	x29, x30, [sp], 224
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 76
	.cfi_restore 77
	.cfi_restore 74
	.cfi_restore 75
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
.L153:
	.cfi_restore_state
	adrp	x1, .LC0
	mov	x2, 2
	add	x1, x1, :lo12:.LC0
	b	.L139
.L184:
	bl	_ZSt16__throw_bad_castv
.L180:
	bl	_ZSt17__throw_bad_allocv
.L183:
	bl	_ZSt17__throw_bad_allocv
.L182:
	bl	_ZSt17__throw_bad_allocv
.L181:
	bl	_ZSt17__throw_bad_allocv
.LEHE5:
.L156:
	mov	x19, x0
	add	x0, sp, 176
	bl	_ZNSt12_Vector_baseIfSaIfEED2Ev
.L147:
	add	x0, sp, 152
	bl	_ZNSt12_Vector_baseIiSaIiEED2Ev
	mov	x0, x19
.LEHB6:
	bl	_Unwind_Resume
.LEHE6:
.L157:
	mov	x19, x0
	b	.L147
.L155:
	mov	x19, x0
	b	.L147
	.cfi_endproc
.LFE7436:
	.global	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA7436:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE7436-.LLSDACSB7436
.LLSDACSB7436:
	.uleb128 .LEHB0-.LFB7436
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB7436
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L157-.LFB7436
	.uleb128 0
	.uleb128 .LEHB2-.LFB7436
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L155-.LFB7436
	.uleb128 0
	.uleb128 .LEHB3-.LFB7436
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L156-.LFB7436
	.uleb128 0
	.uleb128 .LEHB4-.LFB7436
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L155-.LFB7436
	.uleb128 0
	.uleb128 .LEHB5-.LFB7436
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L156-.LFB7436
	.uleb128 0
	.uleb128 .LEHB6-.LFB7436
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
.LLSDACSE7436:
	.section	.text.startup
	.size	main, .-main
	.align	2
	.p2align 4,,11
	.type	_GLOBAL__sub_I__Z15generate_matrixi, %function
_GLOBAL__sub_I__Z15generate_matrixi:
.LFB8178:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	mov	x0, x19
	bl	_ZNSt8ios_base4InitC1Ev
	mov	x1, x19
	adrp	x2, __dso_handle
	ldr	x19, [sp, 16]
	add	x2, x2, :lo12:__dso_handle
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	adrp	x0, _ZNSt8ios_base4InitD1Ev
	add	x0, x0, :lo12:_ZNSt8ios_base4InitD1Ev
	b	__cxa_atexit
	.cfi_endproc
.LFE8178:
	.size	_GLOBAL__sub_I__Z15generate_matrixi, .-_GLOBAL__sub_I__Z15generate_matrixi
	.section	.init_array,"aw"
	.align	3
	.xword	_GLOBAL__sub_I__Z15generate_matrixi
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC3:
	.xword	1099511627904
	.xword	4398046511616
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	_ZStL8__ioinit, %object
	.size	_ZStL8__ioinit, 1
_ZStL8__ioinit:
	.zero	1
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align	3
	.type	DW.ref.__gxx_personality_v0, %object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.xword	__gxx_personality_v0
	.hidden	__dso_handle
	.ident	"GCC: (GNU) 10.3.1"
	.section	.note.GNU-stack,"",@progbits
