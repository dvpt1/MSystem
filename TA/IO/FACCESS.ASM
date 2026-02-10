; FACCESS.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------	Открыть файл, если нет создать
func	faccess,<near path>,,,public
	mov	DX, path
	mov	AX, 3D02h	; Open
	int	21h
	if$	<c>
		xor	CX, CX
		mov	AH, 3Ch	; Creat
		int	21h
	endif$
endf	<word>

END
