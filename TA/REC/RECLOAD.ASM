; RECLOAD.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	io.mac
include	rec.e

$define	__BX	BX
;	_fcmp,<byte is_coder>
mfunc	_BX,<byte is_coder>

.CODE

;------	Читать запись из файла
func	recload,<near rec>,<SI>,4,public
	Nz	EQU	[BP]-4
	mov	SI, rec
	frecno	<RCHANDLE>,<Nz>
	fread	<BX,* RCBUFFER,RCSIZE>,<AX>
	fseek	<BX,Nz>
	if$	<<<BX RCCODER> ne NIL>>
	 _BX	<TRUE>
	endif$
endf

END
