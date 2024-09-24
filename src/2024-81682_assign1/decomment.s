	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 14, 0	sdk_version 14, 4
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	wzr, [x29, #-4]
	mov	w8, #1
	stur	w8, [x29, #-12]
	mov	w8, #-1
	stur	w8, [x29, #-16]
	stur	wzr, [x29, #-24]
	b	LBB0_1
LBB0_1:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_46 Depth 2
                                        ;     Child Loop BB0_31 Depth 2
                                        ;     Child Loop BB0_26 Depth 2
	str	wzr, [sp, #32]
	bl	_getchar
	stur	w0, [x29, #-8]
	ldur	w8, [x29, #-8]
	adds	w8, w8, #1
	cset	w8, ne
	tbnz	w8, #0, LBB0_3
	b	LBB0_2
LBB0_2:
	b	LBB0_56
LBB0_3:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-8]
	sturb	w8, [x29, #-17]
	ldur	w8, [x29, #-24]
	subs	w8, w8, #0
                                        ; kill: def $x8 killed $w8
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	subs	x8, x8, #6
	cset	w8, hi
	tbnz	w8, #0, LBB0_51
; %bb.4:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	x11, [sp, #24]                  ; 8-byte Folded Reload
	adrp	x10, lJTI0_0@PAGE
	add	x10, x10, lJTI0_0@PAGEOFF
Ltmp0:
	adr	x8, Ltmp0
	ldrsw	x9, [x10, x11, lsl #2]
	add	x8, x8, x9
	br	x8
LBB0_5:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #47
	cset	w8, ne
	tbnz	w8, #0, LBB0_7
	b	LBB0_6
LBB0_6:                                 ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #1
	stur	w8, [x29, #-24]
	b	LBB0_17
LBB0_7:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #34
	cset	w8, ne
	tbnz	w8, #0, LBB0_9
	b	LBB0_8
LBB0_8:                                 ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #2
	stur	w8, [x29, #-24]
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	b	LBB0_16
LBB0_9:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #39
	cset	w8, ne
	tbnz	w8, #0, LBB0_11
	b	LBB0_10
LBB0_10:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #3
	stur	w8, [x29, #-24]
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	b	LBB0_15
LBB0_11:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #60
	cset	w8, ne
	tbnz	w8, #0, LBB0_13
	b	LBB0_12
LBB0_12:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #6
	stur	w8, [x29, #-24]
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	b	LBB0_14
LBB0_13:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	b	LBB0_14
LBB0_14:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_15
LBB0_15:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_16
LBB0_16:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_17
LBB0_17:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_51
LBB0_18:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #47
	cset	w8, ne
	tbnz	w8, #0, LBB0_20
	b	LBB0_19
LBB0_19:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #32
	sturb	w8, [x29, #-17]
	mov	w8, #4
	stur	w8, [x29, #-24]
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	b	LBB0_24
LBB0_20:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #42
	cset	w8, ne
	tbnz	w8, #0, LBB0_22
	b	LBB0_21
LBB0_21:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #32
	sturb	w8, [x29, #-17]
	mov	w8, #5
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-12]
	stur	w8, [x29, #-16]
	mov	w8, #1
	stur	w8, [x29, #-28]
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	b	LBB0_23
LBB0_22:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	x9, sp
	mov	x8, #47
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_printf
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	stur	wzr, [x29, #-24]
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	bl	_printf
	b	LBB0_23
LBB0_23:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_24
LBB0_24:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_51
LBB0_25:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_26
LBB0_26:                                ;   Parent Loop BB0_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #10
	cset	w8, eq
	tbnz	w8, #0, LBB0_28
	b	LBB0_27
LBB0_27:                                ;   in Loop: Header=BB0_26 Depth=2
	bl	_getchar
	sturb	w0, [x29, #-17]
	b	LBB0_26
LBB0_28:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-24]
	b	LBB0_51
LBB0_29:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #42
	cset	w8, ne
	tbnz	w8, #0, LBB0_36
	b	LBB0_30
LBB0_30:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_31
LBB0_31:                                ;   Parent Loop BB0_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #42
	cset	w8, ne
	tbnz	w8, #0, LBB0_33
	b	LBB0_32
LBB0_32:                                ;   in Loop: Header=BB0_31 Depth=2
	bl	_getchar
	sturb	w0, [x29, #-17]
	b	LBB0_31
LBB0_33:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #47
	cset	w8, ne
	tbnz	w8, #0, LBB0_35
	b	LBB0_34
LBB0_34:                                ;   in Loop: Header=BB0_1 Depth=1
	stur	wzr, [x29, #-28]
	stur	wzr, [x29, #-24]
	b	LBB0_35
LBB0_35:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_36
LBB0_36:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #10
	cset	w8, ne
	tbnz	w8, #0, LBB0_38
	b	LBB0_37
LBB0_37:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	b	LBB0_38
LBB0_38:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_51
LBB0_39:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #34
	cset	w8, ne
	tbnz	w8, #0, LBB0_41
	b	LBB0_40
LBB0_40:                                ;   in Loop: Header=BB0_1 Depth=1
	stur	wzr, [x29, #-24]
	b	LBB0_41
LBB0_41:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_51
LBB0_42:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #39
	cset	w8, ne
	tbnz	w8, #0, LBB0_44
	b	LBB0_43
LBB0_43:                                ;   in Loop: Header=BB0_1 Depth=1
	stur	wzr, [x29, #-24]
	b	LBB0_44
LBB0_44:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_51
LBB0_45:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_46
LBB0_46:                                ;   Parent Loop BB0_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #62
	cset	w8, eq
	tbnz	w8, #0, LBB0_50
	b	LBB0_47
LBB0_47:                                ;   in Loop: Header=BB0_46 Depth=2
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	bl	_getchar
	sturb	w0, [x29, #-17]
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #32
	cset	w8, ne
	tbnz	w8, #0, LBB0_49
	b	LBB0_48
LBB0_48:                                ;   in Loop: Header=BB0_46 Depth=2
	b	LBB0_49
LBB0_49:                                ;   in Loop: Header=BB0_46 Depth=2
	b	LBB0_46
LBB0_50:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w10, [x29, #-17]
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-24]
	b	LBB0_51
LBB0_51:                                ;   in Loop: Header=BB0_1 Depth=1
	ldursb	w8, [x29, #-17]
	subs	w8, w8, #10
	cset	w8, ne
	tbnz	w8, #0, LBB0_53
	b	LBB0_52
LBB0_52:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-12]
	add	w8, w8, #1
	stur	w8, [x29, #-12]
	b	LBB0_53
LBB0_53:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #32]
	subs	w8, w8, #0
	cset	w8, eq
	tbnz	w8, #0, LBB0_55
	b	LBB0_54
LBB0_54:
	b	LBB0_56
LBB0_55:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_1
LBB0_56:
	ldur	w8, [x29, #-28]
	subs	w8, w8, #1
	cset	w8, ne
	tbnz	w8, #0, LBB0_58
	b	LBB0_57
LBB0_57:
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x0, [x8]
	ldur	w9, [x29, #-16]
                                        ; implicit-def: $x8
	mov	x8, x9
	mov	x9, sp
	str	x8, [x9]
	adrp	x1, l_.str.1@PAGE
	add	x1, x1, l_.str.1@PAGEOFF
	bl	_fprintf
	mov	w8, #1
	stur	w8, [x29, #-4]
	b	LBB0_59
LBB0_58:
	stur	wzr, [x29, #-4]
	b	LBB0_59
LBB0_59:
	ldur	w0, [x29, #-4]
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
	.cfi_endproc
	.p2align	2
lJTI0_0:
	.long	LBB0_5-Ltmp0
	.long	LBB0_18-Ltmp0
	.long	LBB0_39-Ltmp0
	.long	LBB0_42-Ltmp0
	.long	LBB0_25-Ltmp0
	.long	LBB0_29-Ltmp0
	.long	LBB0_45-Ltmp0
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"%c"

l_.str.1:                               ; @.str.1
	.asciz	"Error: line %d: unterminated comment\n"

.subsections_via_symbols
