; MEMCMP.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Сравнить участки памяти count byte (cld)
func	memcmp,<near dest,near src,CX count>,<SI,DI>,,public
	jcxz	refusal
	mov	DI, src
	mov	SI, dest
	push	DS
	pop	ES
	cld
	repe	cmpsb
refusal:
endf

END
