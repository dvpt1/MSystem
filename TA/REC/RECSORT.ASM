; RECSORT.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include sys.mac
include	mem.mac
include	rec.m
include	rec.e


;	_fcmp
$define	__DI	DI
mfunc	_DI,<near field1,near field2>
;	- сравнить -
;endf

.CODE

;------	Сортировка массива файла
func	recsort,<near rec,near _fcmp>,<SI,DI>,9,public
	old_buffer	EQU	word ptr [BP]-2
	old_filter	EQU	word ptr [BP]-4
	new_buffer1	EQU	word ptr [BP]-6
	new_buffer2	EQU	word ptr [BP]-8
	is_swap		EQU	byte ptr [BP]-9
	reccount	<* rec>,<AX>
	if$	<AX a 1> {
	 recbuffer	<* rec,* NIL>,<old_buffer>
	 recfilter	<* rec,* NIL>,<old_filter>
	 mov	SI, rec
	 getmem	<RCSIZE>,<new_buffer1>
	 getmem	<RCSIZE>,<new_buffer2>
	 mov	DI, _fcmp
	 mov	is_swap, TRUE
	 while	<is_swap e TRUE> {
	  mov	is_swap, FALSE
	  recbuffer	<* rec,* old_buffer>
	  recgotop	<* rec>
	  recbuffer	<* rec,* new_buffer1>
	  recload	<* rec>
	  cycle
	   recbuffer	<* rec,* new_buffer2>
	   recnext	<* rec>,<AL>
	   if$	<AL e TRUE>
	    break
	   endif$
	   recload	<* rec>
	   _DI	<* new_buffer1,* new_buffer2>
	   if$	<a>	; buffer1 > buffer2
	    recbuffer	<* rec,* old_buffer>
	    recprev	<* rec>
	    recbuffer	<* rec,* new_buffer2>
	    recsave	<* rec>
	    recbuffer	<* rec,* old_buffer>
	    recnext	<* rec>
	    recbuffer	<* rec,* new_buffer1>
	    recsave	<* rec>
	    mov	is_swap, TRUE
	   else$
	    memcpy	<* new_buffer1,* new_buffer2,RCSIZE>
	   endif$
	  continue }
	  endcyc
	 endwh	}
	 freemem	<* new_buffer1>
	 freemem	<* new_buffer2>
	 recbuffer	<* rec,* old_buffer>
	 recfilter	<* rec,* old_filter>
	 recgotop	<* rec>
	endif$
endf

END
