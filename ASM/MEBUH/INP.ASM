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

include mb.m

.CODE

func	Inserting,,,,public
	recinsert	<@ rec_A>
endf	<word	2>

func	Deleting,,,,public
	recdelete	<@ rec_A>
endf	<word	2>

func	Inputing,<word RecCur>,<SI>,1,public
	old_color	EQU	[BP]-1
	if$	<<<AX RecCur> ne 0>> {
	 getcolor	,<old_color>
	 openwin	< 0, 2,79, 4,@ box_main,InptAttr>
	 mov	SI, buf_A
	 setcolor	<DebAttr>
	 wherexy	,<CL,DL>
	 sayxy	< 0, 1,@ space,@ f_s>
	 setcolor	<old_color>
	 get	<@ DEBET_NAME,@ f_name>
	 setcolor	<DebAttr>
	 say	<@ space,@ f_s>
	 setcolor	<old_color>
	 get	<@ DEBET_QUAN,@ f_quan>
	 setcolor	<DebAttr>
	 say	<@ space,@ f_s>
	 setcolor	<KreAttr>
	 say	<@ space,@ f_s>
	 setcolor	<old_color>
	 get	<@ KREDIT_NAME,@ f_name>
	 setcolor	<KreAttr>
	 say	<@ space,@ f_s>
	 setcolor	<old_color>
	 get	<@ KREDIT_QUAN,@ f_quan>
	 setcolor	<KreAttr>
	 say	<@ space,@ f_s>
	 setcolor	<old_color>
	 cursor_on
	 read <1,* NIL>
	 cursor_off
	 if$	<cs:isdata e TRUE>
	  recsave <@ rec_A>
	 endif$
	 closewin
	 setcolor	<old_color>
	endif$
endf	<word	2>

END
