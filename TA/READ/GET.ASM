; GET.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	conio.mac
include	read.m

.CODE

;------ Показывает переменную в тек.поз. экрана и добавляет ее в список ждущих GETов
func	get,<near value,near format>,,,public
	wherexy	,<DL,CL>
	getxy	<DX,CX,* value,* format>
endf

END
