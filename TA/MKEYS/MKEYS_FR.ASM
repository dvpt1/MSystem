; MKEYS_FR.ASM
; Конюхов Д.Л.
.MODEL SMALL
include	msystem.mac
include	mmacros.mac
include	sys.mac
include	conio.mac
include string.mac
include mouse.mac
include	color.m
include	mkeys.m
include	mkeys.e
.CODE
;------ Рисует строку меню
func	mkeys_fr,<byte X,byte Y,word mkeys,near skeys,near nkeys>,<DI>,1,public
	old_color	EQU	[BP]-1
	if$	<<<AX cs:CountKeys> b MAXKEYS>> {
	 getcolor ,<old_color>
	 mouse_off
	 gotoxy	<X,Y>
	 setcolor	<cs:HotAttr>
	 cputs	<* skeys>
	 strlen	<* skeys>,<DI>
	 setcolor	<cs:GetAttr>
	 cputs	<* nkeys>
	 strlen	<* nkeys>,<AX>
	 add	DI, AX
	 mindex	BX, cs:CountKeys, SIZEKEYS
	 add	BX, cs:PointerKeys
	 mov	AL, X
	 mov	[BX], AL
	 mov	AH, Y
	 mov	[BX]+1, AH
	 mov	DX, mkeys
	 mov	[BX]+2, DX
	 mov	[BX]+4, DI
	 inc	cs:CountKeys
	 mouse_on
	 setcolor <old_color>
	endif$
endf
END
