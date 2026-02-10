; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include say.m

.CODE

begin	START,100h,BEG,L
s	db 'String',0
c	db 'Char[]'
b	db 100
w	dw 10000
d	dd 1000000
bb	db 01010101b
wb	dw 0000000011111111b
fms	db '%S',0
fc6	db '%C6',0
fb3	db '%B3',0
fw5	db '%W5',0
fd10	db '%D10',0
fb$	db '$B',0
fw$	db '$W',0
fb@	db '@B',0
fw@	db '@W',0
BEG:
	initcon
	setcolor <01110000b>
	clrscr
	setcolor <01111111b>
	sayxy	<1,1,@ s,@ fms>
	sayxy	<1,2,@ c,@ fc6>
	sayxy	<1,3,@ b,@ fb3>
	sayxy	<1,4,@ w,@ fw5>
	sayxy	<1,5,@ d,@ fd10>
	sayxy	<1,6,@ b,@ fb$>
	sayxy	<1,7,@ w,@ fw$>
	sayxy	<1,8,@ bb,@ fb@>
	sayxy	<1,9,@ wb,@ fw@>

	halt	<1>

end	START
