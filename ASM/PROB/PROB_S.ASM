; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include conio.mac
include string.mac
;include mbios.mac
;include mdos.mac

.CODE

begin	START,100h,BEG,L
s	db	'This is test!!!',0
cm	= (GREEN shl 4) + BLUE
BEG:
	initcon
	setcolor <cm>
	gotoxy	<1,1>
;	strdel	<@ s,5,3>
	strins	<'@',@ s,16>
	cputs	<@ s>

	int	20h

end	START
