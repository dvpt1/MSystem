; FARRELEASE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Изменить far длину памяти в куче
func	farrelease,<far memory,dword bytes>,,,public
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
	les	AX, memory
	mov	AH, 4Ah
	int	21h
endf

END
