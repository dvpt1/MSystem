; FCREAT.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Создать файл
func	fcreat,<near path,word attr>,,,public
	mov	DX, path
	mov	CX, attr
	mov	AH, 3Ch
	int	21h
endf	<word>

END
