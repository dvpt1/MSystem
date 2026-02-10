; SETCOLOR.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac

.CODE

;------ Устанавливает цвет
func	setcolor,<AL color>,,,public
	mov	cs:ScrnAttr, color
endf

END
