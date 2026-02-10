; DRAWTENJ.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mmacros.mac

.CODE

;------ Рисует тень
func	drawtenj,<byte left,byte top,byte right,byte bottom>,<DI>,,public
	LoadAddress	<ES>,<cs:ScrnSegm>
	mov	BH, 00000111b
	for	CL, top, bottom
	GetVideoOff	left,CL,cs:ScrnCurX,DI
	for	CH, left, right
	mov	ES:[DI]+1, BH
	inc	DI
	inc	DI
	endfor
	endfor
endf

END
