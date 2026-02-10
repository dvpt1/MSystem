; MB.ASM
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include stov.mac
include say.m
include read.m
include float.mac

size_com = 20000+256
len_stack= 20000
len_vars = 20000

.CODE
BEGIN	START,100h,_main,{
q1	dq	123456789.123456789
q2	dq	67.77
q3	dq	77.777
f_f	db	'%F12',0
f_@w	db	'@W',0
func	main
 cli
 mov	SP, size_com+len_stack
 sti
 farrelease	<* CS 00,00 size_com+len_stack+len_vars>
 initcon
 release	<* size_com+len_stack,0>
 initsys
 initfloat
 clrscr

;	FNSTCW	cs:FLAGS87
;	FWAIT
;	sayxy	<20,12,@ cs:FLAGS87,@ f_@w>

 sayxy	<20, 7,@ q1,@ f_f>
 sayxy	<20, 8,@ q2,@ f_f>
 sayxy	<20, 9,@ q3,@ f_f>
 getxy	<20,10,@ q1,@ f_f>
 getxy	<20,11,@ q2,@ f_f>
 read	<1,* NIL>
 addf	q1,q2,q3
 sayxy	<20,12,@ q3,@ f_f>

 halt	<0>
endf
END	START
