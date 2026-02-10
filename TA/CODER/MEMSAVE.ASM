; MEMSAVE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac
include	coder.m

.CODE

;------	Сохpанить участок памяти
func	memsave,<near mem_beg,near mem_end>,,,public
	mov	CX, mem_end
	sub	CX, mem_beg
	inc	CX
	comsave	<* mem_beg,CX>
endf

END
