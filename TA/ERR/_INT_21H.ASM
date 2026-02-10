; _INT_21H.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mmacros.mac
include	mbios.mac

.CODE

common	<byte	call_int21h	FALSE>

fint	_int_21h
	sti
	if$	<AH e 0Ah>
	 push	CX
	 repeat
	  pause 1000
	  kbdstatus
	 until	<z>
	 pop	CX
	 mov	AH, 0Ah
	endif$
	or	AH, AH
	if$	<z>
	 mov	AH, 4Ch
	endif$
	mov	cs:call_int21h, TRUE
	pushf
	db	9Ah
old21o	dw	?
old21s	dw	?
	mov	cs:call_int21h, FALSE
endi	<ret	2>

END
