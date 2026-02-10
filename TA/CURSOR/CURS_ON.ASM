; CURSOR_ON.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Установить курсор
func	cursor_on,,,,public
	mov	CX, 0607h
	mov	AH, 01h
	int	10h
endf

END
