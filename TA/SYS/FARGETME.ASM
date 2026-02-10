; FARGETMEM.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Выделить far память из кучи
func	fargetmem,<dword bytes>,,,public
	mov	BX, bytes	; BX=DX:BX/16
	mov	CL, 4
	shr	BX, CL
	mov	DX, bytes+2
	mov	CL, 12
	shl	DX, CL
	or	BX, DX
	mov	AX, bytes
	test	AX, 0000000000001111b
	if$	<nz>
	 inc	BX
	endif$
	mov	AH, 48h
	int	21h
	mov	DX, AX
	xor	AX, AX
endf	<far AX DX>

END
