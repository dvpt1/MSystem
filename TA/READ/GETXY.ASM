; GETXY.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include	sys.mac
include	conio.mac
include	color.m
include	say.m
include	read.m
include	read.e

.CODE

;------ Показывает переменную в указ.поз. экрана и добавляет ее в список ждущих GETов
func	getxy,<byte X,byte Y,near value,near format>,,1,public
	old_color	EQU	[BP]-1
	if$	<<<AX cs:CountRead> b MAXREAD>>
	 getcolor ,<old_color>
	 setcolor <cs:SayAttr>
	 sayxy	<X,Y,* value,* format>
	 if$	<<<AX cs:PointerRead> e NIL>>
	  getmem <MAXREAD*SIZEREAD>,<cs:PointerRead>
	 endif$
	 mindex	BX, cs:CountRead, SIZEREAD
	 add	BX, cs:PointerRead
	 mov	AL, X
	 mov	[BX], AL
	 mov	AH, Y
	 mov	[BX]+1, AH
	 mov	DX, value
	 mov	[BX]+2, DX
	 mov	DX, format
	 mov	[BX]+4, DX
	 inc	cs:CountRead
	 setcolor <old_color>
	endif$
endf

END
