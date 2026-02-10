; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include exta.mac

sizecom	= 5000+256

.CODE

begin	START,100h,BEG,L
c0	db 'BLACK = 0',0
c1	db 'BLUE = 1',0
c2	db 'GREEN = 2',0
c3	db 'CYAN = 3',0
c4	db 'RED = 4',0
c5	db 'MAGENTA = 5',0
c6	db 'BROWN = 6',0
c7	db 'LIGHTGRAY = 7',0
c8	db 'DARKGRAY = 8',0
c9	db 'LIGHTBLUE = 9',0
c10	db 'LIGHTGREEN = 10',0
c11	db 'LIGHTCYAN = 11',0
c12	db 'LIGHTRED = 12',0
c13	db 'LIGHTMAGENTA = 13',0
c14	db 'YELLOW = 14',0
c15	db 'WHITE = 15',0

fms	db '%S',0

BEG:

	initsys
	release	<* sizecom,0>
	initcon
	clrscr
	setcolor <BLACK>
	sayxy	<1,1,@ c0,@ fms>
	setcolor <BLUE>
	sayxy	<1,2,@ c1,@ fms>
	setcolor <GREEN>
	sayxy	<1,3,@ c2,@ fms>
	setcolor <CYAN>
	sayxy	<1,4,@ c3,@ fms>
	setcolor <RED>
	sayxy	<1,5,@ c4,@ fms>
	setcolor <MAGENTA>
	sayxy	<1,6,@ c5,@ fms>
	setcolor <BROWN>
	sayxy	<1,7,@ c6,@ fms>
	setcolor <LIGHTGRAY>
	sayxy	<1,8,@ c7,@ fms>
	setcolor <DARKGRAY>
	sayxy	<1,9,@ c8,@ fms>
	setcolor <LIGHTBLUE>
	sayxy	<1,10,@ c9,@ fms>
	setcolor <LIGHTGREEN>
	sayxy	<1,11,@ c10,@ fms>
	setcolor <LIGHTCYAN>
	sayxy	<1,12,@ c11,@ fms>
	setcolor <LIGHTRED>
	sayxy	<1,13,@ c12,@ fms>
	setcolor <LIGHTMAGENTA>
	sayxy	<1,14,@ c13,@ fms>
	setcolor <YELLOW>
	sayxy	<1,15,@ c14,@ fms>
	setcolor <WHITE>
	sayxy	<1,16,@ c15,@ fms>

	halt	<1>

end	START
