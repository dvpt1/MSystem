; RECGOBOT.ASM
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

;------	В конец файла
func	recgobot,<near rec>,<SI,DI>,,public
	reccount <* rec>,<SI>
	if$	<SI e 0>
	 exit	<byte	TRUE>
	endif$
	mov	DI, SI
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
	 dec	DI
	 recgoto <* rec,DI>
	 if$	<DI b 1>
	  exit	<byte TRUE>
	 endif$
	continue
	endcyc
endf	<byte	FALSE>

END
