; PROB_CHOISE.ASM
; 21.03.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include scroll.m

.CODE

BEGIN	START,100h,BEG,{

BEG:
	initcon
	setcolor <00100111b>
	scroll	<UP,1,5,5,40,10>

	halt	<1>

END	START
