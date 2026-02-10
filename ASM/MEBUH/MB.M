; MB.M
; Конюхов Д.Л.

.XLIST

;-----	Пpоцедуpы
mfunc	Inserting,,<word>,extrn
mfunc	Deleting,,<word>,extrn
mfunc	Inputing,<word RecCur>,<word>,extrn
mfunc	Sorting,,<word>,extrn
mfunc	Dating,,<word>,extrn
mfunc	menupull,,,extrn

;-----	Константы
;	базы данных A
buf_A	EQU	word ptr rec_A[4]
LEN_NAME=25
LEN_QUAN= 8
len_A	=LEN_NAME+LEN_QUAN+LEN_NAME+LEN_QUAN
DEBET_NAME	EQU	[SI]
DEBET_QUAN	EQU	[SI+LEN_NAME]
KREDIT_NAME	EQU	[SI+LEN_NAME+LEN_QUAN]
KREDIT_QUAN	EQU	[SI+LEN_NAME+LEN_QUAN+LEN_NAME]
;	базы данных B
buf_B	EQU	word ptr rec_B[4]
len_B	=LEN_NAME+LEN_QUAN
DEB_NAME	EQU	[DI]
DEB_QUAN	EQU	[DI+LEN_NAME]
;	базы данных C
buf_C	EQU	word ptr rec_C[4]
len_C	=LEN_NAME+LEN_QUAN
KRE_NAME	EQU	[DI]
KRE_QUAN	EQU	[DI+LEN_NAME]

;-----	Пеpеменные
;	базы данных A
mextrn	<byte	file_A>
mextrn	<word	rec_A>
;	базы данных B
mextrn	<byte	file_B>
mextrn	<word	rec_B>
;	базы данных C
mextrn	<byte	file_C>
mextrn	<word	rec_C>
;	шаблонов
mextrn	<byte	f_name>
mextrn	<byte	f_quan>
mextrn	<byte	f_s>
mextrn	<byte	f_w4>
;	циклов
mextrn	<byte	done>
mextrn	<byte	retr_cho>
mextrn	<word	rmark>
;	цветов
mextrn	<dword	MainAttr>
mextrn	<dword	InptAttr>
mextrn	<dword	MenuAttr>
mextrn	<byte	LblAttr>
mextrn	<byte	DebAttr>
mextrn	<byte	KreAttr>
;	pазные
mextrn	<byte	box_main>
mextrn	<byte	box_menu>
mextrn	<byte	space>
mextrn	<byte	snull>
mextrn	<word	ii>
mextrn	<qword	val0>
mextrn	<qword	tmpf>

.XLIST
