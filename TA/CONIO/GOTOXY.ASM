; GOTOXY.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac

.CODE

;------ Устанавливает позицию курсора
func	gotoxy,<DL x,DH y>,,,public
	add	x, cs:ScrnMinX
	add	y, cs:ScrnMinY
	mov	BH, cs:ScrnPage
	mov	AH, 02h
	int	10h
endf

END
