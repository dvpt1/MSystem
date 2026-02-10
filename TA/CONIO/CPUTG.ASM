; CPUTG.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include mbios.mac
include	conio.mac

.CODE

;------ Выводит на экран строку символов
func	cputg,<near value,word len,word pos>,<SI,DI>,,public
	LoadAddress	DS,*,SI,value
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
	 if$	<BX e pos>
	  mov	DX, CX
	  PutCursorXY	<,,cs:ScrnPage>
	  mov	AH, cs:ScrnAttr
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
	 inc	BX
	 inc	SI
	endwh
endf

END
