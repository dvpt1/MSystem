; FRECNO.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Определить текущую позицию в файле (DX * 65536) + AX - байт
func	frecno,<BX handle>,,,public
	xor	CX, CX		; Смещение
	xor	DX, DX		; в байтах
	mov	AX, 4201h	; Offset относ. текущей поз.
	int	21h
endf	<dword>

END
