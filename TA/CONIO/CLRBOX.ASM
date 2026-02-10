; CLRBOX.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac

.CODE

;------ Очистить заданную область экрана
func	clrbox,<byte left,byte top,byte right,byte bottom>,,,public
	mov	CL, cs:ScrnMinX
	add	CL, left
	mov	CH, cs:ScrnMinY
	add	CH, top
	mov	DL, cs:ScrnMinX
	add	DL, right
	mov	DH, cs:ScrnMinY
	add	DH, bottom
	mov	BH, cs:ScrnAttr
	mov	AX, 0600h
	int	10h
	mov	DL, cs:ScrnMinX
	add	DL, left
	mov	DH, cs:ScrnMinY
	add	DH, top
	mov	BH, cs:ScrnPage
	mov	AH, 02h		; Устан. поз. курс.
	int	10h
endf

END
