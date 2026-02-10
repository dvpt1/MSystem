; FSEEK.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Изменение позиции для чтения/записи
func	fseek,<BX handle,dword pos>,,,public
	mov	DX, word ptr pos
	mov	CX, word ptr pos+2
	mov	AX, 4200h	; Offset относ. начала файла
	int	21h
endf	<dword>

END
