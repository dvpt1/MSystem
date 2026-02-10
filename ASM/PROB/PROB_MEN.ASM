; 21.10.91
; Š®­îå®¢ „.‹.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include mouse.mac
include kbd.mac
include cursor.m
include color.m
include key.m
include menu.m
include say.m

sizecom=10000+256

.CODE

begin	START,100h,BEG,L

m1	db 'ÿString 1',0
m2	db 'Sÿtring 2',0
m3	db 'Stÿring 3',0
m4	db 'Strÿing 4',0

func	UserFunc,<byte mode,word opzi,near pstruc>,<SI,DI>
	mov	AX, 1
	mov	DL, mode
	switch	DL,<0,1>
	case	1
	 mov	SI, pstruc
	 gotoxy	<1,10>
	 cputs	<* [SI]+2>
	 mov	AX, 1
	case	2
	 mov	AL, cs:key_AL
	 switch	AL,<CRKEY,ESCKEY,20h>
	  mov	AX, 1
	 case	1
	  mov	SI, pstruc
	  gotoxy <[SI],[SI]+1>
	  cgets	<* [SI]+2>
	  mov	AX, 3
	 case	2
	  mov	AX, 0
	 case	3
	  mov	AX, 2
	 endcase
	endcase
endf	<word>

otwet	dw	2
w5	db	'%W5',0

BEG:
	initcon
	release	<* sizecom,0>
	initsys
	initmouse
	setcolor <00100111b>
	clrscr
	cursor_off
	mouse_on

	sayxy	<20,1,@ cs:HeapTop,@ w5>
	setcolor <cs:SayAttr>

	menufrom <1,1,@ m1,TRUE>
	menufrom <1,2,@ m2,TRUE>
	menufrom <1,3,@ m3,FALSE>
	menufrom <1,4,@ m4,TRUE>
	sayxy	<20,2,@ cs:HeapTop,@ w5>
	menuto	<otwet,* NIL>,<otwet>
	sayxy	<20,3,@ cs:HeapTop,@ w5>
	sayxy	<20,20,@ otwet,@ w5>

	mouse_off
	cursor_on
	halt	<1>

end	START
