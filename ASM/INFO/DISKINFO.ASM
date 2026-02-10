; ADIR.ASM
; 15.05.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include exta.mac
include dir.mac

sizecom	= 5000+256

.CODE

	org	80h
sdta	label	byte

BEGIN	START,100h,BEG,{

total	dd 0

f_s	db '%S',0
f_d	db '%D',0

m_mem	db ' всего, ',0
m_free	db ' свободно.',0


BEG:
	initsys
	release	<* sizecom,0>
	initcon
	clrscr
	diskmem	<0>,<total>
	sayxy	< 0,cs:ScrnMinY,@ total,@ f_d>
	say	<@ m_mem,@ f_s>
	diskfree <0>,<total>
	say	<@ total,@ f_d>
	say	<@ m_free,@ f_s>
	halt	<1>

END	START
