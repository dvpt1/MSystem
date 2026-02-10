; CPUTS.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include mbios.mac
include	conio.mac

.CODE

;------ Выводит на экран строку символов ASCIIZ
func	cputs,<near String>,<SI,DI>,,public
	LoadAddress	DS,*,SI,String
	LoadAddress	ES,cs:ScrnSegm
	GetCursorXY	<cs:ScrnPage>,<DL,DH,CX>
	mov	CX, DX
	GetVideoOff	CL,CH,cs:ScrnCurX,DI
	mov	AH, cs:ScrnAttr
	cld
	while	<<<AL [SI]> ne 0>>
		stosw
		if$	<CL b cs:ScrnMaxX>
			inc	CL
		else$
			if$	<CH b cs:ScrnMaxY>
				inc	CH
			else$
				mov	CH, cs:ScrnMinY
			endif$
			mov	CL, cs:ScrnMinX
			GetVideoOff	CL,CH,cs:ScrnCurX,DI
			mov	AH, cs:ScrnAttr
		endif$
		inc	SI
	endwh
	mov	DX, CX
	PutCursorXY	<,,cs:ScrnPage>
endf

END
