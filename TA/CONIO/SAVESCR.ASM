; SAVESCR.ASM
; 12.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mmacros.mac

.CODE

;------ Запоминает экран в указанных координатах в переменной
func	savescr,<byte left,byte top,byte right,byte bottom,near dest>,<SI,DI>,,public
	LoadAddress	<DS>,<*>,<SI>,<dest>
	LoadAddress	<ES>,<cs:ScrnSegm>
	for	CL, top, bottom
	GetVideoOff	left,CL,cs:ScrnCurX,DI
	for	CH, left, right
	mov	AX, ES:[DI]
	mov	[SI], AX
	inc	SI
	inc	SI
	inc	DI
	inc	DI
	endfor
	endfor
endf

END
