; RECSAVE.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	io.mac
include	rec.e

$define	__BX	BX
;	_fcmp,<byte is_coder>
mfunc	_BX,<byte is_coder>

.CODE

;------	Писать запись в файл
func	recsave,<near rec>,<SI>,4,public
	Nz	EQU	[BP]-4
	mov	SI, rec
	if$	<<<BX RCCODER> ne NIL>>
	 _BX	<FALSE>
	endif$
	frecno	<RCHANDLE>,<Nz>
	fwrite	<BX,* RCBUFFER,RCSIZE>,<AX>
	fseek	<BX,Nz>
endf

END
