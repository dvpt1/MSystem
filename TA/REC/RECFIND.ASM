; RECFIND.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include rec.m
include rec.e

$define	__DI	DI
;	_fcmp
mfunc	_DI

.CODE

;------	Последовательный поиск
func	recfind,<near rec,near _fcmp>,<SI,DI>,2,public
	Nz	EQU	[BP]-2
	recrecno <* rec>,<Nz>
	if$	<AX ne 0>
	 mov	SI, rec
	 mov	DI, _fcmp
	 cycle
	  recnext	<* SI>,<AL>
	  if$	<AL e TRUE>
	   recgoto	<* SI,Nz>
	   recload	<* SI>
	   break
	  endif$
	  recload	<* SI>
	  _DI
	  if$	<nc>
	   break
	  endif$
	 continue
	 endcyc
	endif$
endf

END
