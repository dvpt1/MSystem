; WINDOW.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac

.CODE

;------ Установка окна
func	window,<CL left,CH top,DL right,DH bottom>,,,public
	mov	cs:ScrnMinY, top
	mov	cs:ScrnMinX, left
	mov	cs:ScrnMaxY, bottom
	mov	cs:ScrnMaxX, right
	mov	AH, 02h		; Устан. поз. курс.
	mov	BH, cs:ScrnPage
	mov	DH, cs:ScrnMinY
	mov	DL, cs:ScrnMinX
	int	10h
endf

END
