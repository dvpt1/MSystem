; CPUTP.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include mbios.mac
include	conio.mac

.CODE

;------ Выводит на экран строку символов ASCIIZ
func	cputp,<near String,byte HotAttr>,<SI,DI>,,public
	LoadAddress	DS,*,SI,String
	LoadAddress	ES,cs:ScrnSegm
	GetCursorXY	<cs:ScrnPage>,<DL,DH,CX>
	mov	CX, DX
	GetVideoOff	CL,CH,cs:ScrnCurX,DI
	mov	AH, cs:ScrnAttr
	mov	BL, 00h
	cld
	while	<<<AL [SI]> ne 0>>
		if$	<AL e 255>
			inc	SI
			mov	AL, [SI]
			mov	BL, AL
			and	AH, 11110000b
			or	AH, HotAttr
			stosw
			mov	AH, cs:ScrnAttr
		else$
			stosw
		endif$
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
endf	<byte	BL>

END
