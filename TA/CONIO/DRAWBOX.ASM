; DRAWBOX.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mmacros.mac

.CODE

;------ Рисует рамку
func	drawbox,<byte left,byte top,byte right,byte bottom,near box>,<SI,DI>,,public
	mov	SI, box
	LoadAddress	<ES>,<cs:ScrnSegm>
	mov	BH, cs:ScrnAttr
	for	CL, top, bottom,, {
	GetVideoOff	left,CL,cs:ScrnCurX,DI
	for	CH, left, right
	switch	CL,<top,bottom>
		switch	CH,<left,right>
		mov	BL, [SI]+8
		case	1
		mov	BL, [SI]+3
		case	2
		mov	BL, [SI]+7
		endcase
	case	1
		switch	CH,<left,right>
		mov	BL, [SI]+1
		case	1
		mov	BL, [SI]
		case	2
		mov	BL, [SI]+2
		endcase
	case	2
		switch	CH,<left,right>
		mov	BL, [SI]+5
		case	1
		mov	BL, [SI]+6
		case	2
		mov	BL, [SI]+4
		endcase
	endcase
	mov	ES:[DI], BX
	inc	DI
	inc	DI
	endfor
	endfor	}
endf

END
