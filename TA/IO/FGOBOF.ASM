; FGOBOF.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Переместить указатель позиции в начало файла
func	fgobof,<BX handle>,,,public
	xor	CX, CX		; Смещение
	xor	DX, DX		; в байтах
	mov	AX, 4200h	; Offset относ. начала файла
	int	21h
endf	<dword>

END
