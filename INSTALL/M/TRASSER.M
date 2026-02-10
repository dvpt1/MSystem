.XLIST

; TRASSER.M
; Автор: Конюхов Д.Л.

;------
TRASSER1	macro
	local	@mark
	mov	byte ptr @mark, 00
@mark:
endm
;------
TRASSER2	macro	TRASSER
	local	@m1,@m2
	push	CS
	pop	DS
	mov	byte ptr @m1+1, 00
@m1:	jmp	short @m2
	jmp	TRASSER
@m2:
endm
;------
TRASSER3	macro	TRASSER
	local	@m1,@m2
	push	DI
	push	CS
	push	CS
	pop	ES
	pop	DS
	mov	DI, offset @m1
	stc
	cld
	mov	AL, 88h
	stosb
@m1:	cmp	AL, byte ptr @m1
	jnc	@m2
	jmp	TRASSER
@m2:
	pop	DI
endm
;------
TRASSER4	macro	TRASSER
	local	@m
	push	CS
	push	CS
	pop	DS
	pop	SS
	pushf
	pop	AX
	test	AH, 1
	jz	@m
	jmp	TRASSER
@m:
endm

.LIST
