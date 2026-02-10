; DIV32.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include msystem.mac

.CODE

;
func	div32,<dword val1,dword val2>,<SI,DI>,,public
	mov	cx,1
	mov	di,cx
	mov	ax,val1
	mov	dx,val1+2
	mov	bx,val2
	mov	cx,val2+2
	or	cx,cx			; Zero ?
	jnz	l_06D9			; Jump if not zero
	or	dx,dx			; Zero ?
	jz	l_073E			; Jump if zero
	or	bx,bx			; Zero ?
	jz	l_073E			; Jump if zero
l_06D9:
	test	di,1
	jnz	l_06FB			; Jump if not zero
	or	dx,dx			; Zero ?
	jns	l_06ED			; Jump if not sign
	neg	dx
	neg	ax
	sbb	dx,0
	or	di,0Ch
l_06ED:
	or	cx,cx			; Zero ?
	jns	l_06FB			; Jump if not sign
	neg	cx
	neg	bx
	sbb	cx,0
	xor	di,4
l_06FB:
	mov	bp,cx
	mov	cx,20h
	push	di
	xor	di,di			; Zero register
	xor	si,si			; Zero register
l_0705:
	shl	ax,1			; Shift w/zeros fill
	rcl	dx,1			; Rotate thru carry
	rcl	si,1			; Rotate thru carry
	rcl	di,1			; Rotate thru carry
	cmp	di,bp
	jb	l_071C			; Jump if below
	ja	l_0717			; Jump if above
	cmp	si,bx
	jb	l_071C			; Jump if below
l_0717:
	sub	si,bx
	sbb	di,bp
	inc	ax
l_071C:
	loop	l_0705			; Loop if cx > 0
	pop	bx
	test	bx,2
	jz	l_072B			; Jump if zero
	mov	ax,si
	mov	dx,di
	shr	bx,1			; Shift w/zeros fill
l_072B:
	test	bx,4
	jz	l_0738			; Jump if zero
	neg	dx
	neg	ax
	sbb	dx,0
l_0738:
	jmp	short l_0749
l_073E:
	div	bx			; ax,dx rem=dx:ax/reg
	test	di,2
	jz	l_0748			; Jump if zero
	mov	ax,dx
l_0748:
	xor	dx,dx			; Zero register
l_0749:
endf	<dword>

END
