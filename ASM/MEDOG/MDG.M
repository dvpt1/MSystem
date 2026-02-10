; MDG.M
; Конюхов Д.Л.

.XLIST

;-----	Пpоцедуpы
mfunc	Inserting,,<word>,extrn
mfunc	Deleteing,,<word>,extrn
mfunc	Inputing,<word RecCur>,<word>,extrn
mfunc	Sorting,,<word>,extrn

;-----	Константы
buf_A	EQU	word ptr rec_A[4]
LEN_NUMBER=3
LEN_CUSTOMER=35
LEN_DATBEG=8
LEN_DATEND=8
LEN_SUMMA=9
LEN_TITLES=70
LEN_ADDRESS=70
LEN_PHONE=70
LEN_MARKE=10
len_A	=	LEN_NUMBER+LEN_CUSTOMER+LEN_DATBEG+LEN_DATEND+LEN_SUMMA+LEN_TITLES+LEN_ADDRESS+LEN_PHONE+LEN_MARKE
NUMBER		EQU	[SI]
CUSTOMER	EQU	[SI+LEN_NUMBER]
DATBEG		EQU	[SI+LEN_NUMBER+LEN_CUSTOMER]
DATEND		EQU	[SI+LEN_NUMBER+LEN_CUSTOMER+LEN_DATBEG]
SUMMA		EQU	[SI+LEN_NUMBER+LEN_CUSTOMER+LEN_DATBEG+LEN_DATEND]
TITLES		EQU	[SI+LEN_NUMBER+LEN_CUSTOMER+LEN_DATBEG+LEN_DATEND+LEN_SUMMA]
ADDRESS		EQU	[SI+LEN_NUMBER+LEN_CUSTOMER+LEN_DATBEG+LEN_DATEND+LEN_SUMMA+LEN_TITLES]
PHONE		EQU	[SI+LEN_NUMBER+LEN_CUSTOMER+LEN_DATBEG+LEN_DATEND+LEN_SUMMA+LEN_TITLES+LEN_ADDRESS]
MARKE		EQU	[SI+LEN_NUMBER+LEN_CUSTOMER+LEN_DATBEG+LEN_DATEND+LEN_SUMMA+LEN_TITLES+LEN_ADDRESS+LEN_PHONE]

;-----	Пеpеменные
;	базы данных
mextrn	<byte	n_file>
mextrn	<word	rec_A>
;	шаблонов
mextrn	<byte	f_number>
mextrn	<byte	f_customer>
mextrn	<byte	f_date>
mextrn	<byte	f_summa>
mextrn	<byte	f_marke>
mextrn	<byte	f_titles>
mextrn	<byte	f_address>
mextrn	<byte	f_phone>
mextrn	<byte	f_s>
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

.XLIST
