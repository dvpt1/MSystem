; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include mbios.mac
include exta.mac
include kbd.mac

.CODE

begin	START,100h,BEG,L
char	db 'Char - ',0
scan	db 'Scan - ',0
shex	db ' hex - ',0
s	db '%S',0
b3	db '%B3',0
b$	db '$B',0
BEG:
	initcon
	repeat
	KBDRead	,<cs:key_AL,cs:key_AH>
	sayxy	<1,1,@ char,@ s>
	say	<@ cs:key_AL,@ b3>
	say	<@ shex,@ s>
	say	<@ cs:key_AL,@ b$>
	sayxy	<1,2,@ scan,@ s>
	say	<@ cs:key_AH,@ b3>
	say	<@ shex,@ s>
	say	<@ cs:key_AH,@ b$>
	until	<cs:key_AL e ESCKEY>

	halt	<1>

end	START
