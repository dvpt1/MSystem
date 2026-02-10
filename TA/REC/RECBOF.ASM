; RECBOF.ASM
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

;------ Hачало файла
func	recbof,<near rec>,<SI>,,public
	reccount <* rec>,<SI>
	if$	<SI e 0>
	 exit	<byte TRUE>
	endif$
	recrecno <* rec>,<AX>
	if$	<AX ae 1>
	 mov	AL, FALSE
	else$
	 mov	AL, TRUE
	endif$
endf	<byte>

END
