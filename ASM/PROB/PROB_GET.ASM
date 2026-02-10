; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include mouse.mac
include kbd.mac
include cursor.m
include read.m
include say.m
include key.m

sizecom	= 10000+256

.CODE

begin	START,100h,BEG,L
s	db 'String',0
c	db 'Char[]'
b	db 100
w	dw 10000
d	dd 1000000
fms	db '%S',0
fc6	db '%C6',0
fb3	db '%B3',0
fw5	db '%W5',0
fd10	db '%D10',0
fb$	db '$B',0
fw$	db '$W',0

func	UserFunc,<byte mode,word curget,near pstruc>,<SI,DI>
	mov	AX, 1
	mov	DL, mode
	switch	DL,<0,1>
	case	1
	 mov	BX, pstruc
	 sayxy	<1,10,* [BX]+2,* [BX]+4>
	 mov	AX, 1
	case	2
	 mov	AL, cs:key_AL
	 switch	AL,<CRKEY,ESCKEY,20h>
	  mov	AX, 1
	 case	1
	  mov	AX, 3
	 case	2
	  mov	AX, 0
	 case	3
	  mov	AX, 2
	 endcase
	endcase
endf	<word>

otwet	dw 2

BEG:
	initcon
	release	<* sizecom,0>
	initsys
	initmouse
	setcolor <00100111b>
	clrscr
	mouse_on

	sayxy	<20,1,@ cs:HeapTop,@ fw5>
	getxy	<1,1,@ s,@ fms>
	getxy	<1,2,@ c,@ fc6>
	getxy	<1,3,@ b,@ fb3>
	getxy	<1,4,@ w,@ fw5>
	getxy	<1,5,@ d,@ fd10>
	getxy	<1,6,@ b,@ fb$>
	getxy	<1,7,@ w,@ fw$>
	
	sayxy	<20,2,@ cs:HeapTop,@ fw5>
	read	<otwet,@ _UserFunc>,<otwet>
	sayxy	<20,3,@ cs:HeapTop,@ fw5>

	mouse_off
	halt	<1>

end	START
