; RECINS.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include sys.mac
include io.mac
include string.mac
include mem.mac
include rec.e

$define	__BX	BX
;	_fempty
mfunc	_BX

$define	____BX	BX
;	_fcoder,<byte is_coder>
mfunc	___BX,<byte is_coder>

.CODE

;------	Вставить запись в файл
func	recinsert,<near rec>,<SI>,6,public
	Nz	EQU	[BP]-4
	buf	EQU	[BP]-6
	mov	SI, rec
	if$	<<<BX RCEMPTY> ne NIL>>
	 _BX
	endif$
	if$	<<<BX RCCODER> ne NIL>>
	 ___BX	<TRUE>
	endif$
	frecno	<RCHANDLE>,<Nz>
	fgoeof	<BX>
	fwrite	<BX,* RCBUFFER,RCSIZE>,<AX>
	getmem	<RCSIZE>,<buf>
	fseek	<BX,Nz>
	push	word ptr Nz+2
	push	word ptr Nz
	cycle
	 fread	<BX,* buf,RCSIZE>,<AX>
	 if$	<AX ne RCSIZE>
	  break
	 endif$
	 fseek	<BX,Nz>
	 fwrite <BX,* RCBUFFER,RCSIZE>
	 memcpy <* RCBUFFER,* buf,RCSIZE>
	 frecno <BX>,<Nz>
	continue
	endcyc
	pop	word ptr Nz
	pop	word ptr Nz+2
	fseek	<BX,Nz>
	freemem <* buf>
endf

END
