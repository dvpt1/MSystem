; SAYXY.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include stov.mac
include say.m

.CODE

;------ Выводит на экран переменную по формату в координатах
func	sayxy,<byte X,byte Y,near value,near format>,,,public
	gotoxy	<X,Y>
	say	<* value,* format>
endf

END
