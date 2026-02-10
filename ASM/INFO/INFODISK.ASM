; INFO_PSP

; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include exta.mac
include mdos.mac

.CODE

begin	START,100h,BEG,L
pic	db '╔══════════════════════════════════════════════════════════════════════════════╗',0
	db '║                         Структура корневого сектора                          ║',0
	db '╚══════════════════════════════════════════════════════════════════════════════╝',0
	db 'Смещ.  Длина Содержимое',0
	db '▀▀▀▀▀▀ ▀▀▀▀▀ ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀',0
	db ' +0      3  │JMP│ xx xx │                     NEAR-переход на код загрузки',0
	db ' +3      8  │IBM    3.2 │ OEM-имя компании и версия системы',0
	db '+0bH     2  │SectSiz│  байт на сектор    ═══════════════════ начало BPB ══════╗',0
	db '+0dH     1  │ClustSiz  секторов на единицу распределения (кластер)             ║',0
	db '+0eH     2  │ResSecs│  резервных секторов (секторов перед первой FAT)          ║',0
	db '+10H     1  │FatCnt    число таблиц FAT                                        ║',0
	db '+11H     2  │RootSiz│  макс.число 32-байтовых элементов корневого оглавления   ║',0
	db '+13H     2  │TotSecs│  общее число секторов на носителе (раздел DOS)           ║',0
	db '+15H     1  │Media     дескриптор носителя (то же, что 1-й байт FAT)           ║',0
	db '+16H     2  │FatSize│  число секторов в одной FAT    ═════════ конец BPB ═════╝',0
	db '+18H     2  │TrkSecs│  секторов на дорожку (цилиндр)',0
	db '+1aH     2  │HeadCnt│  число головок чтения/записи (поверхностей)',0
	db '+1bH     2  │HidnSec│  спрятанных секторов (исп. в схемах разделения)',0
	db ' 1eH        размер форматированной порции корневого сектора',0
	db '            начало кода и данных загрузки',0
	db '────────────────────────────────────────────────────────────────────────────────',0,0
; RootSector	struc
IMP	db 3 dup(0)
IBM	db 8 dup(0)
SectSiz	dw 0
ClustSiz db 0
ResSecs	dw 0
FatCnt	db 0
RootSiz	dw 0
TotSecs	dw 0
Media	db 0
FatSize	dw 0
TrkSecs	dw 0
HeadCnt	dw 0
HidnSec	dw 0
	db	512 dup(0)
; RootSector	ends
disk	db ?
fms	db '%S',0
fc8	db '%C8',0
fb3	db '%B3',0
fw5	db '%W5',0
fd10	db '%D10',0
fb$	db '$B',0
fw$	db '$W',0
BEG:
	initsys
	initcon
	GetDrive ,<disk>
	AbsRead	<disk,1,0,@ IMP>
	pop	DX
	setcolor <01110000b>
	clrscr
	drawtxt	<0,0,@ pic>
	setcolor <01111111b>
	sayxy	<14, 5,@ IMP,@ fb$>
	sayxy	<18, 5,@ IMP+1,@ fw$>
	sayxy	<14, 6,@ IBM,@ fc8>
	sayxy	<14, 7,@ SectSiz,@ fw5>
	sayxy	<14, 8,@ ClustSiz,@ fb3>
	sayxy	<14, 9,@ ResSecs,@ fw5>
	sayxy	<14,10,@ FatCnt,@ fb3>
	sayxy	<14,11,@ RootSiz,@ fw5>
	sayxy	<14,12,@ TotSecs,@ fw5>
	sayxy	<14,13,@ Media,@ fb3>
	sayxy	<14,14,@ FatSize,@ fw5>
	sayxy	<14,15,@ TrkSecs,@ fw5>
	sayxy	<14,16,@ HeadCnt,@ fw5>
	sayxy	<14,17,@ HidnSec,@ fw5>

	halt	<1>

end	START
