; INP.ASM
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
include say.m
include read.m
include key.m

include mdg.m

.CODE

func	Inserting,,,,public
	recappend	<@ rec_A>
endf	<word	2>

func	Deleteing,,,,public
	recdelete	<@ rec_A>
endf	<word	2>

func	Inputing,<word RecCur>,<SI>,,public
	if$	<<<AX RecCur> ne 0>> {
	 mov	SI, buf_A
	 wherexy	,<CL,DL>
	 getxy	<CX,DX,@ NUMBER,@ f_number>
	 say	<@ space,@ f_s>
	 get	<@ CUSTOMER,@ f_customer>
	 say	<@ space,@ f_s>
	 get	<@ DATBEG,@ f_date>
	 say	<@ space,@ f_s>
	 get	<@ DATEND,@ f_date>
	 say	<@ space,@ f_s>
	 get	<@ SUMMA,@ f_summa>
	 say	<@ space,@ f_s>
	 get	<@ MARKE,@ f_marke>
	 getxy	< 9,21,@ TITLES,@ f_titles>
	 getxy	< 9,22,@ ADDRESS,@ f_address>
	 getxy	< 9,23,@ PHONE,@ f_phone>
	 cursor_on
	 read <1,* NIL>
	 cursor_off
	 if$	<cs:isdata e TRUE>
	  recsave <@ rec_A>
	 endif$
	endif$
endf	<word	2>

END
