; FREAD.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Читает файл
func	fread,<BX handle,near buf,CX count>,,,public
	mov	DX, buf
	mov	AH, 3Fh
	int	21h
endf	<word>

END
