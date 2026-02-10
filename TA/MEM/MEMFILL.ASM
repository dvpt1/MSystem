; MEMFILL.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Заполнить область памяти символом заполнителем (cld)
func	memfill,<byte char,near src,CX count>,<DI>,,public
	jcxz	refusal
	mov	AL, char
	mov	DI, src
	push	DS
	pop	ES
	cld
	rep	stosb
refusal:
endf

END
