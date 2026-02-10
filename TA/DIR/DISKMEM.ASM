; DISKMEM.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Всего памяти на диске в байтах
func	diskmem,<DL ndisk>,,,public
	mov	AH, 36h
	int	21h
	if$	<AX ne 0FFFFh>
	 xor	AH, AH
	 mov	BX, DX
	 mul	CX
	 mul	BX
	else$
	 xor	AX, AX
	 xor	DX, DX
	endif$
endf	<dword>

END
