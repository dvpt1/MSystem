; CPUTC.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include mbios.mac
include	conio.mac

.CODE

;------ Выводит на экран массив символов char[]
func	cputc,<near String,word len>,<SI,DI>,,public
	LoadAddress	DS,*,SI,String
	LoadAddress	ES,cs:ScrnSegm
	GetCursorXY	<cs:ScrnPage>,<DL,DH,CX>
	mov	CX, DX
	GetVideoOff	CL,CH,cs:ScrnCurX,DI
	mov	AH, cs:ScrnAttr
	mov	BX, 1
	cld
	while	<BX be len>
		mov	AL, [SI]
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
		inc	BX
	endwh
	mov	DX, CX
	PutCursorXY	<,,cs:ScrnPage>
endf

END
