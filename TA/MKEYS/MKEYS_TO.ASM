; MKEYS_TO.ASM
; Конюхов Д.Л.
.MODEL SMALL
include	msystem.mac
include	mmacros.mac
include	mouse.mac
include	key.m
include	mkeys.e
.CODE
common	<word	PointerKeys NIL>	; Указатель KEYS
common	<word	CountKeys NULL>		; Количество KEYS
common	<word	CurrentKeys NIL>	; Пpедидущий KEYS
;------ Интерактивный выбор элемента списка меню
func	mkeys_to,,<SI,DI>,,public
	if$	<<<AL cs:key_mouse> e 0>>
	 exit
	endif$
	if$	<<<AL cs:key_press> e 0>>
	 exit
	endif$
	for	BX 1 cs:CountKeys
	 mov	DX, BX
	 dec	DX
	 mindex SI, SIZEKEYS, DX
	 add	SI, cs:PointerKeys
	 mov	CL, [SI]
	 mov	CH, [SI]+1
	 mov	DL, CL
	 add	DL, [SI]+4
	 if$	<cs:mouse_Y e CH AND,cs:mouse_X ae CL AND,cs:mouse_X b DL>
	  mov	AX, [SI]+2
	  mov	word ptr cs:key_AL, AX
	  break
	 endif$
	endfor
endf
END
