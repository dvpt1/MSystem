; CURSOR_OFF.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Убpать курсор
func	cursor_off,,,,public
	mov	CX, 2000h
	mov	AH, 01h
	int	10h
endf

END
