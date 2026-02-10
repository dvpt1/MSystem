; RECAPEND.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	io.mac
include	rec.e

$define	__BX	BX
;	_fempty
mfunc	_BX

$define	____BX	BX
;	_fcoder,<byte is_coder>
mfunc	___BX,<byte is_coder>

.CODE

;------	Добавить запись в файл
func	recappend,<near rec>,<SI>,4,public
	Nz	EQU	[BP]-4
	mov	SI, rec
	if$	<<<BX RCEMPTY> ne NIL>>
	 _BX
	endif$
	if$	<<<BX RCCODER> ne NIL>>
	 ___BX	<TRUE>
	endif$
	fgoeof	<RCHANDLE>
	frecno	<BX>,<Nz>
	fwrite	<BX,* RCBUFFER,RCSIZE>,<AX>
	fseek	<BX,Nz>
endf

END
