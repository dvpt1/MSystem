; FTRUNC.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Усекает размер файла до текущей позиции в файле
func	ftrunc,<BX handle>,,,public
	xor	CX, CX
	mov	AH, 40h
	int	21h
endf

END
