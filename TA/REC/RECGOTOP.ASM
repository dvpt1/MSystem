; RECGOTOP.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	io.mac
include	math.mac
include	rec.m
include	rec.e

$define	__BX	BX
;	_fcmp
mfunc	_BX

.CODE

;------	В начало файла
func	recgotop,<near rec>,<SI,DI>,,public
	reccount <* rec>,<SI>
	if$	<SI e 0>
	 exit	<byte	TRUE>
	endif$
	mov	DI, 1
	recgoto	<* rec,DI>
	cycle
	 recload	<* rec>
	 mov	BX, rec
	 if$	<<<BX [BX]+10> ne NIL>>	; filter
	  _BX
	  if$	<nc>
	   break
	  endif$
	 else$
	  break
	 endif$
	 inc	DI
	 recgoto <* rec,DI>
	 if$	<DI a SI>
	  exit	<byte	TRUE>
	 endif$
	continue
	endcyc
endf	<byte	FALSE>

END
