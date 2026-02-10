; INFO_PSP

; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include io.mac
include math.mac
include mouse.mac
include read.m
include read.e
include say.m

size_com=10000+256
len_stack=15000

.CODE

begin	START,100h,BEG,L
pic	db '╔══════════════════════════════════════════════════════════════════════════════╗',0
	db '║                        Структура заголовка файла EXE                         ║',0
	db '╚══════════════════════════════════════════════════════════════════════════════╝',0
	db 'Смещ.  Длина Содержимое',0
	db '▀▀▀▀▀▀ ▀▀▀▀▀ ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀',0
	db ' +0      2  │4Dh 5aH│ "подпись" файла .EXE ("MZ")',0
	db ' +2      2  │PartPag│ длина неполной последней страницы (обычно игнорируется)',0
	db ' +4      2  │PageCnt│ длина образа в 512-байтовых страницах, включая заголовок',0
	db ' +6      2  │ReloCnt│ число элементов в таблице перемещения',0
	db ' +8      2  │HdrSize│ длина заголовка в 16-байтовых параграфах',0
	db '+0aH     2  │MinMem │ минимум требуемой памяти за концом программы (параграфы)',0
	db '+0cH     2  │MaxMem │ максимум требуемой памяти за концом программы (параграфы)',0
	db '+0eH     2  │ReloSS │ сегментное смещение сегмента стека (для установки SS)',0
	db '+10H     2  │ExeSP  │ значение регистра SP (указателя стека) при запуске',0
	db '+12H     2  │ChkSum │ контрольная сумма (отрицательная сумма всех слов в файле)',0
	db '+14H     2  │ExeIP  │ значение регистра IP (указателя команд) при запуске',0
	db '+16H     2  │ReloCS │ сегментное смещение кодового сегмента (для установки CS)',0
	db '+18H     2  │TablOff│ смещение в файле 1-го элемента перемещения (часто 001cH)',0
	db '+1aH     2  │Overlay│ номер оверлея (0 для главного модуля)',0
	db '1cH         размер форматированной порции заголовка EXE',0
	db '────────────────────────────────────────────────────────────────────────────────',0,0
fi	dw	?
;exe	struc
MZ	dw	?
PartPag	dw	?
PageCnt	dw	?
ReloCnt	dw	?
HdrSize	dw	?
MinMem	dw	?
MaxMem	dw	?
ReloSS	dw	?
ExeSP	dw	?
ChkSum	dw	?
ExeIP	dw	?
ReloCS	dw	?
TablOff	dw	?
Overlay	dw	?
;exe	ends
msg1	db	'Размер модуля - ',0
msg2	db	'Размер файла  - ',0
fisize	dd	?
fms	db '%S',0
fc2	db '%C2',0
fb3	db '%B3',0
fw5	db '%W5',0
fd	db '%D',0
fb$	db '$B',0
fw$	db '$W',0
BEG:
 cli
 mov	SP, size_com+len_stack
 sti
 farrelease	<* CS 00,00 size_com+len_stack>
 initcon
 release	<* size_com,0>
 initsys
 initmouse
 setcolor <00100111b>
 clrscr
 mouse_on

	argn	,<AX>
	if$	<AX ne 0> {
	argv	<1,* 81h>
	fopen	<* 81h,F_RDWR>,<fi>
	if$	<nc> {
	fread	<fi,@ MZ,1Ch>
	if$	<AX e 1Ch> {
	setcolor <01110000b>
	clrscr
	drawtxt	<0,0,@ pic>
	setcolor <01111111b>
; ((PageCnt-1)*512)-(HdrSize*16)+PartPag
	mov	SI,PageCnt
	dec	SI
	mul32	<0 SI,0 512>,<fisize>
	mul32	<0 HdrSize,0 16>,<BX CX>
	sub32	<word ptr fisize+2> <word ptr fisize>,CX BX,<word ptr fisize> <word ptr fisize+2>
	xor	CX, CX
	add32	<word ptr fisize+2> <word ptr fisize>,CX PartPag,<word ptr fisize> <word ptr fisize+2>
	sayxy	<14,21,@ msg1,@ fms>
	say	<@ fisize,@ fd>
	fsize	<fi>,<fisize>
	sayxy	<14,22,@ msg2,@ fms>
	say	<@ fisize,@ fd>
;
	sayxy	<14, 5,@ MZ,@ fc2>
	getxy	<14, 6,@ PartPag,@ fw$>
	getxy	<14, 7,@ PageCnt,@ fw$>
	getxy	<14, 8,@ ReloCnt,@ fw$>
	getxy	<14, 9,@ HdrSize,@ fw$>
	getxy	<14,10,@ MinMem,@ fw$>
	getxy	<14,11,@ MaxMem,@ fw$>
	getxy	<14,12,@ ReloSS,@ fw$>
	getxy	<14,13,@ ExeSP,@ fw$>
	getxy	<14,14,@ ChkSum,@ fw$>
	getxy	<14,15,@ ExeIP,@ fw$>
	getxy	<14,16,@ ReloCS,@ fw$>
	getxy	<14,17,@ TablOff,@ fw$>
	getxy	<14,18,@ OverLay,@ fw$>
	read	<1,* NIL>
	if$	<cs:isdata e TRUE>
	fgobof	<fi>
	fwrite	<fi,@ MZ,1Ch>
	endif$
	endif$
	fclose	<fi>
	endif$
	endif$

 mouse_off
 halt	<1>

end	START
