; FWRITE.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Пишет файл
func	fwrite,<BX handle,near buf,CX count>,,,public
	mov	DX, buf
	mov	AH, 40h
	int	21h
endf	<word>

END
