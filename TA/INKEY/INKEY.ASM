; INKEY.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mbios.mac
include	mouse.mac

.CODE

common	<byte	key_AL	0,byte	key_AH	0>	; Управляющие коды клавиш
common	<byte	key_mouse	0>		; Коды "мыши"
common	<byte	key_press	0>		; Hажатие клавиш "мыши"
common	<byte	mouse_X	0,byte	mouse_Y	0>	; Кооpдинаты "мыши"

;------ Читать символ с клавиатуры, если он там есть
func	inkey,,,,public
	cycle
	 kbdstatus
	 if$	<nz>
	  kbdread ,<cs:key_AL,cs:key_AH>
	  mov	cs:key_mouse, 00h
	  break
	 endif$
	 xor	BX, BX
	 mouse_read
	 if$	<BX ne 0>
	  mov	cs:key_mouse, BL
	  mov	AX, CX
	  mov	CL, 3
	  shr	AX, CL
	  shr	DX, CL
	  sub	AL, cs:ScrnMinX
	  sub	DL, cs:ScrnMinY
	  mov	cs:mouse_X, AL
	  mov	cs:mouse_Y, DL
	  dec	BX
	  mouse_press <BX>,<,BX>
	  mov	cs:key_press, BL
	  mov	word ptr cs:key_AL, 0000h
	  break
	 endif$
	continue
	endcyc
endf

END
