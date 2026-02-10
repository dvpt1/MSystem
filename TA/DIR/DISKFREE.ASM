; DISKFREE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Свободной памяти на диске в байтах
func	diskfree,<DL ndisk>,,,public
	mov	AH, 36h
	int	21h
	if$	<AX ne 0FFFFh>
	 xor	AH, AH
	 mul	CX
	 mul	BX
	else$
	 xor	AX, AX
	 xor	DX, DX
	endif$
endf	<dword>

END
