; VARS.ASM
; Š®­îå®¢ „.‹.

.MODEL SMALL

include msystem.mac
include conio.mac
include rec.m

.CODE

;	¡ §  ¤ ­­ëå
common	<byte	n_file	<<'mdg.db',0>>>
common	<label	rec_A	word>
	SREC	<NULL,NULL,NIL,NIL,NIL,NIL,NIL>
;	è ¡«®­ë
common	<byte	f_number	<<'%C3',0>>>
common	<byte	f_customer	<<'%C35',0>>>
common	<byte	f_date		<<'%C8',0>>>
common	<byte	f_summa		<<'%C9',0>>>
common	<byte	f_marke		<<'%C10',0>>>
common	<byte	f_titles	<<'%C70',0>>>
common	<byte	f_address	<<'%C70',0>>>
common	<byte	f_phone		<<'%C70',0>>>
common	<byte	f_s	<<'%S',0>>>
;	æ¨ª«ë
common	<byte	done	TRUE>
common	<byte	retr_cho	FALSE>
common	<word	rmark	0>
;	æ¢¥â 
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
;	p §­®¥
common	<byte	box_main	<<'ÛÛÛÛÛÛÛÛ²',0>>>
common	<byte	box_menu	<<'ÛßÛÛÛÜÛÛ ',0>>>
common	<byte	space	<<' ',0>>>
common	<byte	snull	0>

END
