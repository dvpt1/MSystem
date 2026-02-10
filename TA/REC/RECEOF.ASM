; RECEOF.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include io.mac
include rec.m
include rec.e

$define	__BX	BX
;	_fcmp
mfunc	_BX

.CODE

;------ Конец файла
func	receof,<near rec>,<SI>,,public
	reccount <* rec>,<SI>
	if$	<SI e 0>
	 exit	<byte TRUE>
	endif$
	recrecno <* rec>,<AX>
	if$	<AX be SI>
	 mov	AL, FALSE
	else$
	 mov	AL, TRUE
	endif$
endf	<byte>

END
