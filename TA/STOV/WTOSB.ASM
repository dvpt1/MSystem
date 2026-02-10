; WTOSB.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	stov.mac

.CODE

;------	Преобразует word в string bin
func	wtosb,<byte val,near string>,,,public
	mov	DX, string
	btosb	<val+1,* DX>
	add	DX, 8
	btosb	<val,* DX>
endf

END
