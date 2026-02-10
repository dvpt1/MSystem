; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include stov.mac

.CODE

begin	START,100h,BEG,L
b	dw 23
d	dd 3002100003
s	db '2234567890',24 dup(0)
BEG:
	initcon
;	shtow	<@ s>,<b>
;	btos	<b,@ s,3>
;	wtosh	<b,@ s>
	stod	<@ s>,<d>
	dtos	<d,@ s,0Ah>
	cputs	<@ s>
	halt	<1>

end	START
