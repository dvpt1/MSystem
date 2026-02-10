; MENU.ASM
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include mouse.mac
include kbd.mac
include menu.m
include color.m
include key.m
include say.m
include window.m
include cursor.m

include mb.m

mfunc	menudown1,<byte X1,byte Y1,byte X2,byte Y2>
mfunc	menudown2,<byte X1,byte Y1,byte X2,byte Y2>
mfunc	menudown3,<byte X1,byte Y1,byte X2,byte Y2>
mfunc	menudown4,<byte X1,byte Y1,byte X2,byte Y2>
mfunc	menudown5,<byte X1,byte Y1,byte X2,byte Y2>

.CODE

m1	db '  Учет ',0
m2	db '  Таблица ',0
m3	db '  Печать ',0
m4	db '  Сеpвис ',0
m5	db '  Аpхив ',0

m1_1	db '  Создать {Ins}',0
m1_2	db '  Коppектиp-ть ',0
m1_3	db '  Удалить {Del}',0
m1_4	db '  Печатать {F5}',0
m1_5	db '  Поpядок  {F6}',0
m1_6	db '  Искать   {F7}',0
m1_7	db '  Сумма    {F8}',0
m1_8	db ' Вы ход        ',0
s1_1	db '──────────────',0

m2_1	db '  Балансовых счетов ',0

m3_1	db '  Обоpота ',0
m3_2	db '  Свода   ',0
m3_3	db '  Баланса ',0

m4_1	db ' Hемного обо  мне... ',0
m4_2	db '  Калькулятоp        ',0
m4_3	db '  Шифpатоp           ',0
m4_4	db '  Hастpойка          ',0
s4_1	db '────────────────────',0

m5_1	db '  Загpузить ',0
m5_2	db '  Выгpузить ',0

level	db 0

donepull db	TRUE
donedown db	TRUE

otwet1	 dw 1
otwet2_1 dw 1
otwet2_2 dw 1
otwet2_3 dw 1
otwet2_4 dw 1
otwet2_5 dw 1

func	UserMenu,<byte mode,word opzi,near pstruc>
	mov	AX, 1
	mov	DL, mode
	switch	DL,<1>
	case	1 {
	 if$	<cs:key_mouse ne NULL>
	  mov	BL, cs:mouse_X
	  mov	BH, cs:mouse_Y
	  if$	<BL e 0 AND,BH e 0>
	   mov	word ptr cs:key_AL, LEFTKEY*100h
	  endif$
	  add	BL, cs:ScrnMinX
	  if$	<BL e cs:ScrnMaxX AND,BH e 0>
	   mov	word ptr cs:key_AL, RIGHTKEY*100h
	  endif$
	 endif$
	 mov	CL, cs:key_AL
	 switch	CL,<NULLKEY,ESCKEY> {
	 case	1 {
	  mov	CH, cs:key_AH
	  switch CH,<<LEFTKEY,RIGHTKEY,HOMEKEY,ENDKEY>,<INSKEY,DELRKEY,F6KEY,F7KEY>> {
	  case	1
	   switch level,<2>
	   case 1
	    writekey <cs:key_AL,cs:key_AH>
	    writekey <CRKEY,0>
	    mov	donedown, FALSE
	    mov	AX, 0
	   endcase
	  case 2
	   mov	retr_cho, TRUE
	   mov	donepull, FALSE
	   mov	donedown, FALSE
	   mov	AX, 0
	  endcase
	 case	2 {
	  switch level,<1,2>
	  case 1
	   mov	donepull, FALSE
	  case 2
	   mov	donedown, FALSE
	  endcase
	  mov	AX, 0
	 endcase
	endcase
endf	<word>

func	menupull,,,,public
	openwin	<5,7,75,9,@ box_menu,MenuAttr>
	mov	donepull, TRUE
	while	<donepull e TRUE> {
	 mov	level, 1
	 menufrom < 5,1,@ m1,TRUE>
	 menufrom <15,1,@ m2,TRUE>
	 menufrom <30,1,@ m3,TRUE>
	 menufrom <45,1,@ m4,TRUE>
	 menufrom <60,1,@ m5,TRUE>
	 menuto	<otwet1,@ cs:_UserMenu>,<otwet1>
	 if$	<donepull ne TRUE>
	  break
	 endif$
	 switch AX,<1,2,3,4,5>
	 case 1
	  menudown1	< 9,9,24,19>
	 case 2
	  menudown2	<19,9,39,11>
	 case 3
	  menudown3	<34,9,44,13>
	 case 4
	  menudown4	<49,9,70,16>
	 case 5
	  menudown5	<61,9,73,12>
	 endcase
	endwh	}
	closewin
endf

func	menudown1,<byte X1,byte Y1,byte X2,byte Y2>
	openwin	<X1,Y1,X2,Y2,@ box_menu,MenuAttr>
	mov	donedown, TRUE
	while	<donedown e TRUE> {
	 mov	level, 2
	 menufrom	<1,1,@ m1_1,TRUE>
	 menufrom	<1,2,@ m1_2,TRUE>
	 menufrom	<1,3,@ m1_3,TRUE>
	 menufrom	<1,4,@ m1_4,TRUE>
	 menufrom	<1,5,@ m1_5,TRUE>
	 menufrom	<1,6,@ m1_6,TRUE>
	 menufrom	<1,7,@ m1_7,TRUE>
	 sayxy		<1,8,@ s1_1,@ f_s>
	 menufrom	<1,9,@ m1_8,TRUE>
	 menuto	<otwet2_1,@ cs:_UserMenu>,<otwet2_1>
	 if$	<donedown ne TRUE>
	  break	{
	 endif$
	 switch AX,<1,2,3,4,5,6,7,8>
	  case 1
	   mov	word ptr cs:key_AL, INSKEY*100h
	  case 2
	   mov	word ptr cs:key_AL, CRKEY
	  case 3
	   mov	word ptr cs:key_AL, DELRKEY*100h
	  case 4
	   mov	word ptr cs:key_AL, F5KEY*100h
	  case 5
	   mov	word ptr cs:key_AL, F6KEY*100h
	  case 6
	   mov	word ptr cs:key_AL, F7KEY*100h
	  case 7
	   mov	word ptr cs:key_AL, F8KEY*100h
	  case 8
	   mov	word ptr cs:key_AL, ESCKEY
	 endcase
	 mov	retr_cho, TRUE
	 mov	donepull, FALSE
	 mov	donedown, FALSE
	endwh	}
	closewin
endf

func	menudown2,<byte X1,byte Y1,byte X2,byte Y2>
	openwin	<X1,Y1,X2,Y2,@ box_menu,MenuAttr>
	mov	donedown, TRUE
	while	<donedown e TRUE> {
	 mov	level, 2
	 menufrom	<1,1,@ m2_1,TRUE>
	 menuto	<otwet2_2,@ cs:_UserMenu>,<otwet2_2>
	 if$	<donedown ne TRUE>
	  break
	 endif$
	 switch AX,<1>
	  case 1
	 endcase
	endwh	}
	closewin
endf

func	menudown3,<byte X1,byte Y1,byte X2,byte Y2>
	openwin	<X1,Y1,X2,Y2,@ box_menu,MenuAttr>
	mov	donedown, TRUE
	while	<donedown e TRUE> {
	 mov	level, 2
	 menufrom	<1,1,@ m3_1,TRUE>
	 menufrom	<1,2,@ m3_2,TRUE>
	 menufrom	<1,3,@ m3_3,TRUE>
	 menuto	<otwet2_3,@ cs:_UserMenu>,<otwet2_3>
	 if$	<donedown ne TRUE>
	  break
	 endif$
	 switch AX,<1>
	  case 1
	 endcase
	endwh	}
	closewin
endf

func	menudown4,<byte X1,byte Y1,byte X2,byte Y2>
	openwin	<X1,Y1,X2,Y2,@ box_menu,MenuAttr>
	mov	donedown, TRUE
	while	<donedown e TRUE> {
	 mov	level, 2
	 menufrom	<1,1,@ m4_1,TRUE>
	 sayxy		<1,2,@ s4_1,@ f_s>
	 menufrom	<1,3,@ m4_2,TRUE>
	 menufrom	<1,4,@ m4_3,TRUE>
	 sayxy		<1,5,@ s4_1,@ f_s>
	 menufrom	<1,6,@ m4_4,TRUE>
	 menuto	<otwet2_4,@ cs:_UserMenu>,<otwet2_4>
	 if$	<donedown ne TRUE>
	  break
	 endif$
	 switch AX,<1>
	  case 1
	 endcase
	endwh	}
	closewin
endf

func	menudown5,<byte X1,byte Y1,byte X2,byte Y2>
	openwin	<X1,Y1,X2,Y2,@ box_menu,MenuAttr>
	mov	donedown, TRUE
	while	<donedown e TRUE> {
	 mov	level, 2
	 menufrom	<1,1,@ m5_1,TRUE>
	 menufrom	<1,2,@ m5_2,TRUE>
	 menuto	<otwet2_5,@ cs:_UserMenu>,<otwet2_5>
	 if$	<donedown ne TRUE>
	  break
	 endif$
	 switch AX,<1>
	  case 1
	 endcase
	endwh	}
	closewin
endf

END
