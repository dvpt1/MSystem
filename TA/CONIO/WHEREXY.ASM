; WHEREXY.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac

.CODE

;------ Возвращает позицию курсора
func	wherexy,,,,public
	mov	BH, cs:ScrnPage
	mov	AH, 03h
	int	10h
	sub	DL, cs:ScrnMinX
	sub	DH, cs:ScrnMinY
endf	<DL DL x,DH DH y>

END
