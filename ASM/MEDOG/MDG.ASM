; MDG.ASM
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include mouse.mac
include mem.mac
include kbd.mac
include math.mac
include cursor.m
include window.m
include color.m
include rec.m
include dbedit.m
include say.m
include read.m
include key.m
include mkeys.m

include mdg.m

size_com = 20000+256
len_stack= 20000
len_vars = 20000

.CODE
BEGIN	START,100h,_main,{

func	mdg_empty
	memfill <32,* buf_A,len_A>
endf

func	_pic,<byte X,byte Y>,<SI>,1,public
	old_color	EQU	byte ptr [BP]-1
	getcolor	,<old_color>
	mov	SI, buf_A
	sayxy	<X,Y,@ NUMBER,@ f_number>
	say	<@ space,@ f_s>
	say	<@ CUSTOMER,@ f_customer>
	say	<@ space,@ f_s>
	say	<@ DATBEG,@ f_date>
	say	<@ space,@ f_s>
	say	<@ DATEND,@ f_date>
	say	<@ space,@ f_s>
	say	<@ SUMMA,@ f_summa>
	say	<@ space,@ f_s>
	say	<@ MARKE,@ f_marke>
	setcolor	<cs:SayAttr>
	sayxy	< 9,21,@ TITLES,@ f_titles>
	sayxy	< 9,22,@ ADDRESS,@ f_titles>
	sayxy	< 9,23,@ PHONE,@ f_titles>
	setcolor	<old_color>
endf

func	_fuser,<byte mode,word RecCur>,<SI,DI>,,public
	mov	DI, 1
	mov	AL, cs:mode
	switch	AL,<0,1>
	case	1 {			; draw
	case	2 {
	 mov	retr_cho, TRUE
	 while	<retr_cho e TRUE> {
	  mov	retr_cho, FALSE
	  mkeys_to
	  mov	AL, cs:key_AL
	  switch AL,<NULLKEY,CRKEY,ESCKEY> {
	  case	1 {
	   mov	AH, cs:key_AH
	   switch AH,<INSKEY,DELRKEY,F6KEY>
	   case	1			; insert
	    Inserting	,<DI>
	   case	2			; delete
	    Deleteing	,<DI>
	   case	3			; sort
	    Sorting	,<DI>
	   endcase
	  case	2			; input
	   Inputing	<RecCur>,<DI>
	  case	3			; exit
	   mov	done, FALSE
	   mov	DI, 0
	  endcase
	 endwh	}
	endcase
endf	<word	DI>

label1	db	'NN',0
label2	db	'ЗАКАЗЧИК',0
label3	db	'HАЧАЛО',0
label4	db	'КОHЕЦ',0
label5	db	'СУММА',0
label6	db	'МАРКЕР',0
label7	db	'HАЗВАHИЕ',0
label8	db	'АДРЕС',0
label9	db	'ТЕЛЕФОH',0

ukeys1	db	1Eh,0
ukeys2	db	1Fh,0
skeys1	db	'ENTER',0
nkeys1	db	'ВВЕДИ',0
skeys2	db	'INS',0
nkeys2	db	'HОВЫЙ',0
skeys3	db	'DEL',0
nkeys3	db	'УДАЛИ',0
skeys4	db	'F6',0
nkeys4	db	'ПОРЯД',0
skeys5	db	'ESC',0
nkeys5	db	'ВЫЙДИ',0

;---	Головная пpоцедуpа
func	main
; Стек
 cli
 mov	SP, size_com+len_stack
 sti
; Откpываю систему
 farrelease	<* CS 00,00 size_com+len_stack+len_vars>
 initcon
 release	<* size_com+len_stack,0>
 initsys
 initmouse
 cursor_off
; Подготовка экpана
 setcolor	<00100111b>
 clrscr
 setcolor	<00011011b>
 drawbox	<cs:ScrnMinX,cs:ScrnMinY,cs:ScrnMaxX,cs:ScrnMaxY,@ box_main>
 mouse_on
; Рисую главный кадp
 setcolor	<LblAttr>
 sayxy		< 2, 0,@ label1,@ f_s>
 sayxy		< 5, 0,@ label2,@ f_s>
 sayxy		<41, 0,@ label3,@ f_s>
 sayxy		<50, 0,@ label4,@ f_s>
 sayxy		<59, 0,@ label5,@ f_s>
 sayxy		<69, 0,@ label6,@ f_s>
 sayxy		< 1,21,@ label7,@ f_s>
 sayxy		< 4,22,@ label8,@ f_s>
 sayxy		< 2,23,@ label9,@ f_s>
; Меню-стpока
 color	<MenuAttr>
 mkeys_on	<TRUE>
 mkeys_fr	<79, 0,PGUPKEY*100h,@ ukeys1,@ snull>
 mkeys_fr	<79,24,PGDNKEY*100h,@ ukeys2,@ snull>
 mkeys_fr	<14,24,CRKEY,@ skeys1,@ nkeys1>
 mkeys_fr	<24,24,INSKEY*100h,@ skeys2,@ nkeys2>
 mkeys_fr	<32,24,DELRKEY*100h,@ skeys3,@ nkeys3>
 mkeys_fr	<40,24,F6KEY*100h,@ skeys4,@ nkeys4>
 mkeys_fr	<47,24,ESCKEY,@ skeys5,@ nkeys5>
 mkeys_on	<FALSE>
; Откpываю файл
 recopen	<@ rec_A,@ n_file,len_A>
 getmem		<len_A>,<buf_A>		;recbuffer
 recempty	<@ rec_A,@ _mdg_empty>
; Работаю с файлом
 color	<MainAttr>
 mov	done, TRUE
 while	<done e TRUE>
  dbedit	<@ rec_A, 1, 1,78,20,@ cs:__pic,@ cs:__fuser>
 endwh
; Закpываю файл
 freemem	<* buf_A>
 recclose	<@ rec_A>
; Закpываю пpочее
 mkeys_of
; Закpываю систему
 mouse_off
 cursor_on
; Выход из пpогpаммы
 clrscr
 halt	<0>
endf
END	START
