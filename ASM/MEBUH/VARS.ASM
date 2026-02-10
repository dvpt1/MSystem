; VARS.ASM
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include conio.mac
include rec.m

.CODE

;	база данных A
common	<byte	file_A	<<'mb.db',0>>>
common	<label	rec_A	word>
	SREC	<NULL,NULL,NIL,NIL,NIL,NIL,NIL>
;	база данных B
common	<byte	file_B	<<'debet.db',0>>>
common	<label	rec_B	word>
	SREC	<NULL,NULL,NIL,NIL,NIL,NIL,NIL>
;	база данных C
common	<byte	file_C	<<'kredit.db',0>>>
common	<label	rec_C	word>
	SREC	<NULL,NULL,NIL,NIL,NIL,NIL,NIL>
;	шаблоны
common	<byte	f_name	<<'%C25',0>>>
common	<byte	f_quan	<<'%F12',0>>>
common	<byte	f_s	<<'%S',0>>>
common	<byte	f_w4	<<'%W4',0>>>
;	циклы
common	<byte	done	TRUE>
common	<byte	retr_cho	FALSE>
common	<word	rmark	0>
;	цвета
common	<label	MainAttr	dword>
	db	GREEN*16+WHITE
	db	LIGHTGRAY*16+BLACK
	db	GREEN*16+LIGHTGRAY
	db	GREEN*16+YELLOW
common	<label	InptAttr	dword>
	db	GREEN*16+WHITE
	db	LIGHTGRAY*16+BLACK
	db	GREEN*16+LIGHTGRAY
	db	GREEN*16+YELLOW
common	<label	MenuAttr	dword>
	db	CYAN*16+WHITE
	db	LIGHTGRAY*16+BLACK
	db	CYAN*16+LIGHTGRAY
	db	CYAN*16+YELLOW
common	<byte	LblAttr	<<WHITE*16+BLACK and 01111111b>>>
common	<byte	DebAttr	BLUE*16+WHITE>
common	<byte	KreAttr	RED*16+WHITE>
;	pазное
common	<byte	box_main	<<'████████▓',0>>>
common	<byte	box_menu	<<'█▀███▄██ ',0>>>
common	<byte	space	<<' ',0>>>
common	<byte	snull	0>
common	<word	ii	0>
common	<qword	val0	0.0>
common	<qword	tmpf	0.0>

END
