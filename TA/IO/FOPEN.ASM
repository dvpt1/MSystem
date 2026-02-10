; FOPEN.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Открыть файл
func	fopen,<near path,byte access>,,,public
	mov	DX, path
	mov	AL, access
	mov	AH, 3Dh
	int	21h
endf	<word>

END
