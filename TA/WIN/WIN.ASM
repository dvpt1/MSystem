; WIN.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac
include	conio.mac
include	mouse.mac
include	color.m

SIZEWINDOW=16

;WINDOW	struc
;*pre	dw	? 2	; +0
;*buf	dw	? 2	; +2
;x1	db	? 1	; +4
;y1	db	? 1	; +5
;x2	db	? 1	; +6
;y2	db	? 1	; +7
;attrs	dd	? 4	; +8
;cur_X	db	? 1	; +12
;cur_Y	db	? 1	; +13
;mouseX	db	? 1	; +14
;mouseY	db	? 1	; +15
;WINDOW	ends

.CODE

common	<word	PointerWindow	NIL>

;------ Откpывает окно
func	openwin,<byte X1,byte Y1,byte X2,byte Y2,near fillframe,dword attrs>,<SI>,,public
	mouse_off
	getmem	<SIZEWINDOW>,<SI>
	mov	AX, cs:PointerWindow
	mov	[SI], AX
	xor	AX, AX		;  (X2-X1+1+2)*(Y2-Y1+1+1)*2
	mov	AL, X2
	sub	AL, X1
	add	AL, 3
	xor	DX, DX
	mov	DL, Y2
	sub	DL, Y1
	add	DL, 2
	mul	DX
	shl	AX, 1
	getmem	<AX>,<[SI]+2>
	mov	BL, X2
	add	BL, 2
	mov	DL, Y2
	inc	DL
	savescr	<X1,Y1,BX,DX,* [SI]+2>
	mov	AX, cs:WinMin	; old window
	mov	DX, cs:WinMax
	mov	[SI]+4, AX
	mov	[SI]+6, DX
	color	<attrs>,<[SI]+8>
	wherexy	,<[SI]+12,[SI]+13>
	wmousexy ,<[SI]+14,[SI]+15>
	mov	AL, X1		; tenj
	add	AL, 2
	mov	CL, Y1
	inc	CL
	mov	BL, X2
	add	BL, 2
	mov	DL, Y2
	inc	DL
	drawtenj <AX,CX,BX,DX>
	drawbox	<X1,Y1,X2,Y2,* fillframe>
	window	<X1,Y1,X2,Y2>
	mousewin <X1,Y1,X2,Y2>
	mov	cs:PointerWindow, SI
	mouse_on
endf
;------ Закpывает окно
func	closewin,,<SI>,,public
	mouse_off
	mov	SI, cs:PointerWindow
	mov	BL, cs:ScrnMaxX
	add	BL, 2
	mov	DL, cs:ScrnMaxY
	inc	DL
	restscr	<cs:ScrnMinX,cs:ScrnMinY,BX,DX,* [SI]+2>
	freemem	<* [SI]+2>
	color	<[SI]+8>
	mousewin <[SI]+4,[SI]+5,[SI]+6,[SI]+7>
	window	<[SI]+4,[SI]+5,[SI]+6,[SI]+7>
	gotoxy	<[SI]+12,[SI]+13>
	gmousexy <[SI]+14,[SI]+15>
	mov	AX, [SI]
	mov	cs:PointerWindow, AX
	freemem	<* SI>
	mouse_on
endf

END
