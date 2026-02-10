; FGOEOF.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Переместить указатель позиции в конец файла
func	fgoeof,<BX handle>,,,public
	xor	CX, CX		; Смещение
	xor	DX, DX		; в байтах
	mov	AX, 4202h	; Offset относ. конца файла
	int	21h
endf	<dword>

END
