; SCROLL.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	mouse.mac
include	scroll.m

.CODE

;------ Скpоллинг
func	scroll,<byte direction,byte lines,byte X1,byte Y1,byte X2,byte Y2>,,,public
	mouse_off
	if$	<<<AL  lines> e 0>>
	 clrbox	<X1,Y1,X2,Y2>
	else$	{
	 mov	AH, direction
	 switch	AH,<UP,DOWN,LEFT,RIGHT> {
	 case	1	{
	  mov	DL, Y1
	  add	DL, lines
	  copyscr <X1,DX,X2,Y2,X1,Y1>
	  mov	DL, Y2
	  sub	DL, lines
	  inc	DL
	  clrbox <X1,DX,X2,Y2>
	 case	2	{
	  mov	DL, Y2
	  sub	DL, lines
	  copyscr <X1,Y1,X2,DX,X2,Y2>
	  mov	DL, Y1
	  add	DL, lines
	  dec	DL
	  clrbox <X1,Y1,X2,DX>
	 case	3
	  mov	DL, X1
	  add	DL, lines
	  copyscr <DX,Y1,X2,Y2,X1,Y1>
	  mov	DL, X2
	  sub	DL, lines
	  inc	DL
	  clrbox <DX,Y1,X2,Y2>
	 case	4
	  mov	DL, X2
	  sub	DL, lines
	  copyscr <X1,Y1,DX,Y2,X2,Y2>
	  mov	DL, X1
	  add	DL, lines
	  dec	DL
	  clrbox <X1,Y1,DX,Y2>
	 endcase
	endif$
	mouse_on
endf

END
