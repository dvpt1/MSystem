; ILIB.ASM
; 15.05.93
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include mmacros.mac
include sys.mac
include conio.mac
include string.mac
include dir.mac
include mdos.mac
include say.m

size_com = 1500+256
len_stack= 1000
len_vars= 1000
len_buf	= 255
len_file= 13

.CODE

BEGIN	START,100h,BEG,{

exe_asm	db	'/C tasm.exe ',0
exe_lib	db	'/C tlib.exe ',0
mld_asm	db	'*.asm',0
mld_obj	db	'*.obj',0

senv	db	'COMSPEC',0
pathcom db	24 dup(0)

nam_lib	db	len_file dup(0)
p_buf	dw	NIL

plus	db	' -+',0
eoln	db	13,0

sdta	label	byte
DTA	struc			; Смещение
dreserv	db	15h dup(?)	; +00h	Резервируется
dattr	db	?		; +15h	Атрибут
dtime	dw	?		; +16h	Время создания/модификации
ddate	dw	?		; +18h	Дата создания/модификации
dsize	dd	?		; +1Ah	Размер
dname	db	0Dh dup(?)	; +1Eh	ASCIIZ имя
DTA	ends

BEG:
 cli
 mov	SP, size_com+len_stack
 sti
 farrelease	<* CS 00,00 size_com+len_stack+len_vars>
 initcon
 release	<* size_com+len_stack,0>
 initsys
 argn	,<AX>
 if$	<AX e 0>
  halt	<1>
 endif$
 argv		<1,@ nam_lib>
 _setdta	<@ sdta>
 getmem	<len_buf>,<p_buf>
;	запускаю TASM dname
 findfirst	<ANYFILE,@ mld_asm>
 while	<nc>
  inc	p_buf
  strcat	<* p_buf,@ exe_asm,@ sdta[1Eh]>
  strcat	<* p_buf,* p_buf,@ eoln>
  strlen	<* p_buf>,<AX>
  dec	p_buf
  mov	BX, p_buf
  mov	[BX], AL
  getenv	<@ senv,@ pathcom>
  command	<@ pathcom,* p_buf>
  findnext
 endwh
;	запускаю TLIB nam_lib+dname
 findfirst	<ANYFILE,@ mld_obj>
 while	<nc>
  inc	p_buf
  strcat	<* p_buf,@ exe_lib,@ nam_lib>
  strcat	<* p_buf,* p_buf,@ plus>
  strcat	<* p_buf,* p_buf,@ sdta[1Eh]>
  strcat	<* p_buf,* p_buf,@ eoln>
  strlen	<* p_buf>,<AX>
  dec	p_buf
  mov	BX, p_buf
  mov	[BX], AL
  getenv	<@ senv,@ pathcom>
  command	<@ pathcom,* p_buf>
  findnext
 endwh
;
 freemem	<* p_buf>
 halt	<1>
END	START
