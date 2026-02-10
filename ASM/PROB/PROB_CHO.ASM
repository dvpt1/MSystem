; PROB_CHOISE.ASM
; 21.03.92
; äÆ≠ÓÂÆ¢ Ñ.ã.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include mouse.mac
include mmacros.mac
include kbd.mac
include cursor.m
include choise.m
include key.m

SIZECOM	= 10000

.CODE

BEGIN	START,100h,BEG,{

box1	db '€€€€€€€€∞',0
LstFile	db 'PAY.DOC     ',0
LenLstF	= $-LstFile
	db 'PAY.EXE     ',0
	db 'CONFIG.PAY  ',0
	db 'PAY.DBF     ',0
	db 'DICT1.DBF   ',0
	db 'DICT2.DBF   ',0
	db 'DICT3.DBF   ',0
	db 'DICT4.DBF   ',0
	db 'DICT5.DBF   ',0
	db 'PAY.STR     ',0
	db 'DICT1.STR   ',0
	db 'DICT2.STR   ',0
	db 'DICT3.STR   ',0
	db 'DICT4.STR   ',0
	db 'DICT5.STR   ',0
	db 'ACCOUNT.PAY ',0
	db 'COME.PAY    ',0
	db 'DICTION.PAY ',0
	db 'FILTER.PAY  ',0
	db 'INDEX.PAY   ',0
	db 'JOURNAL.PAY ',0
	db 'ACCOUNT.PRN ',0
	db 'COME.PRN    ',0
	db 'JOURNAL.PRN ',0
	db 'SVOD.PRN    ',0
	db 'VEDO.PRN    ',0
CountLstF=$-LstFile
CountLstF=CountLstF/LenLstF

func	ProcPic,<word InxCur,byte X,byte Y>
	gotoxy	<X,Y>
	mov	CX, InxCur
	dec	CX
	mindex	BX, CX, LenLstF
	cputs	<@ LstFile[BX]>
endf

func	UserFunc,<byte mode,word InxCur>,<SI,DI>
	mov	AX, 1
	mov	DL, mode
	switch	DL,<0,1>
	case	1
	 gotoxy	<1,1>
	 mov	CX, InxCur
	 dec	CX
	 mindex	BX, CX, LenLstF
	 cputs	<@ LstFile[BX]>
	 mov	AX, 1
	case	2
	 mov	AL, cs:key_AL
	 switch	AL,<CRKEY,ESCKEY,20h>
	  mov	AX, 1
	 case	1
	  gotoxy <1,1>
	  mov	CX, InxCur
	  dec	CX
	  mindex BX, CX, LenLstF
	  cgets	<@ LstFile[BX]>
	  mov	AX, 3
	 case	2
	  mov	AX, 0
	 case	3
	  mov	AX, 2
	 endcase
	endcase
endf	<word>

BEG:
	initcon
	release	<* sizecom,0>
	initsys
	initmouse
	setcolor <00100111b>
	clrscr
	cursor_off
	mouse_on

	drawbox <9,9,22,21,@ box1>
	choise	<10,10,21,20,1,CountLstF,@ cs:_ProcPic,@ cs:_UserFunc,1,10>
	
	mouse_off
	cursor_on
	halt	<1>

END	START
