; 21.10.91
; Š®­îå®¢ „.‹.

.MODEL SMALL

include msystem.mac
include conio.mac
include string.mac
;include mbios.mac
;include mdos.mac

.CODE

begin	START,100h,BEG,L
s	db	'This is test!!!',0
box	db	'ÛßÛÛÛÜÛÛ ',0
txt	db	'²²²²²²²²²²²²²²²',0
	db	'²²           ²²',0
	db	'²²  ÿ/Test!!!ÿ\  ²²',0
	db	'²²           ²²',0
	db	'²²²²²²²²²²²²²²²',0,0
cm	= (GREEN shl 4) + BLUE
BEG:
	initcon
	savescr	<5,5,40,22,* 5000>
	copyscr	<5,5,40,22,10,10>
;	textmode <1>
	setcolor <67>
	clrscr
	copyscr	<5,5,40,22,10,10>
	setcolor <92>
	drawtxt	<40,5,@ txt>
	setcolor <cm>
	drawtenj <12,11,22,21>
	window	<11,11,19,19>
	drawbox	<10,10,20,20,@ box>
	clrscr
	gotoxy	<1,1>
	cputs	<@ s>
	strtran	<@ s,@ s,' '>
	cgets	<@ s>
	cgetc	<@ s,10>
	restscr	<5,5,40,22,* 5000>

	int	20h

end	START
