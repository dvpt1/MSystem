; RESTSCR.ASM
; 12.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mmacros.mac

.CODE

;------ Вспоминает экран в указанных координатах из переменной
func	restscr,<byte left,byte top,byte right,byte bottom,near scr>,<SI,DI>,,public
	LoadAddress	<DS>,<*>,<SI>,<scr>
	LoadAddress	<ES>,<cs:ScrnSegm>
	for	CL, top, bottom
	GetVideoOff	left,CL,cs:ScrnCurX,DI
	for	CH, left, right
	mov	AX, [SI]
	mov	ES:[DI], AX
	inc	SI
	inc	SI
	inc	DI
	inc	DI
	endfor
	endfor
endf

END
