; MENUFROM.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include	sys.mac
include	conio.mac
include string.mac
include mouse.mac
include	color.m
include	menu.m
include	menu.e

.CODE

;------ Рисует строку меню в указанных координатах курсора
func	menufrom,<byte X,byte Y,near prmt,byte isnot>,,1,public
	old_color	EQU	[BP]-1
	if$	<<<AX cs:CountMenu> b MAXMENU>> {
	 getcolor ,<old_color>
	 mouse_off
	 gotoxy	<X,Y>
	 if$	<<<AL isnot> e TRUE>>
	  setcolor	<cs:SayAttr>
	  cputp	<* prmt,cs:HotAttr>,<AL>
	 else$
	  setcolor	<cs:NotAttr>
	  cputp	<* prmt,cs:NotAttr>,<AL>
	 endif$
	 chrupr <AL>,<CL>
	 if$	<<<AX cs:PointerMenu> e NIL>>
	  getmem <MAXMENU*SIZEMENU>,<cs:PointerMenu>
	 endif$
	 mindex	BX, cs:CountMenu, SIZEMENU
	 add	BX, cs:PointerMenu
	 mov	AL, X
	 mov	[BX], AL
	 mov	AH, Y
	 mov	[BX]+1, AH
	 mov	DX, prmt
	 mov	[BX]+2, DX
	 mov	[BX]+4, CL
	 mov	CH, isnot
	 mov	[BX]+5, CH
	 inc	cs:CountMenu
	 mouse_on
	 setcolor <old_color>
	endif$
endf

END
