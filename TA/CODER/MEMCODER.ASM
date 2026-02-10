; MEMCODER.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac
include	coder.m

len_key	= 64

.CODE

key_cod	dw 55,62,32,11,36,29,26,38
	dw 59,33,49,31,54,27,24,34
	dw 12,58,57,19,63,14,56,15
	dw 60,16,53, 2,50,48,44,46
	dw  3,37,40, 9,18, 1, 5,30
	dw 10,28,52, 4, 6,20,25,17
	dw 51,41,21, 7,43,23,61,39
	dw  0, 8,13,42,45,35,47,22

;------	Шифpовать/Дешифpовать участок памяти
func	memcoder,<byte cip,near mem_beg,near mem_end>,<SI,DI>,,public
	mov	SI, mem_beg
	mov	DI, SI
	repeat
	 add	DI, len_key
	 if$	<DI a mem_end>
	  mov	DI, mem_end
	 endif$
	 mov	CX, DI
	 sub	CX, SI
	 inc	CX
	 coder	<cip,* SI,CX,@ cs:key_cod,len_key>
	 add	SI, len_key
	until	<SI ae mem_end>
endf

END
