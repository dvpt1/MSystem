; FARMEMFREE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Количество far свободной памяти
func	farmemfree,,,,public
	mov	BX, 0FFFFh
	mov	AH, 48h
	int	21h
	mov	DX, BX		; DX:AX=BX*16
	mov	CL, 12
	shr	DX, CL
	mov	AX, BX
	mov	CL, 4
	shl	AX, CL
endf	<dword	AX DX>

END
