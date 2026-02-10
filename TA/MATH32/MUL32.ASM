; MUL32.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include msystem.mac

.CODE

;
func	mul32,<dword val1,dword val2>,<SI>,,public
	mov	AX, val1
	mov	DX, val1+2
	mov	BX, val2
	mov	CX, val2+2
	xchg	ax,si
	xchg	ax,dx
	test	ax,ax
	jz	l_0699			; Jump if zero
	mul	bx			; dx:ax = reg * ax
l_0699:
	xchg	ax,cx
	test	ax,ax
	jz	l_06A2			; Jump if zero
	mul	si			; dx:ax = reg * ax
	add	cx,ax
l_06A2:
	xchg	ax,si
	mul	bx			; dx:ax = reg * ax
	add	dx,cx
endf	<dword>

END
