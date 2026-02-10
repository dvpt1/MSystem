; CLRSCR.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac

.CODE

;------ Очищает экран
func	clrscr,,,,public
	mov	CH, cs:ScrnMinY
	mov	CL, cs:ScrnMinX
	mov	DH, cs:ScrnMaxY
	mov	DL, cs:ScrnMaxX
	mov	BH, cs:ScrnAttr
	mov	AX, 0600h
	int	10h
	mov	DH, cs:ScrnMinY
	mov	DL, cs:ScrnMinX
	mov	BH, cs:ScrnPage
	mov	AH, 02h		; Устан. поз. курс.
	int	10h
endf

END
