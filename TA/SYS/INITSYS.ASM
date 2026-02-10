; INITSYS.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

common	<word	HeapTop	0>
common	<word	EnvSeg	0>
common	<word	PSPSeg	0>

;------ Инициализировать систему
func	initsys,,,,public
	mov	AH, 62h
	int	21h
	mov	ES, BX
	mov	cs:PSPSeg, BX
	mov	BX, 2Ch
	mov	AX, ES:[BX]
	mov	cs:EnvSeg, AX
endf

END
