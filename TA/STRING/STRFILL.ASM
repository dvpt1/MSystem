; STRFILL.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Дополнить строку ASCIIZ символом заполнителем
func	strfill,<byte char,near src,CX count>,<SI>,,public
	mov	AL, char
	mov	SI, src
	mov	BL, FALSE
	mov	DX, 1
	while	<DX be CX>
	 if$	<BL e FALSE>
	  if$	<<<AH [SI]> e NULL>>
	   mov	BL, TRUE
	   mov	[SI], AL
	  endif$
	 else$
	  mov	[SI], AL
	 endif$
	 inc	DX
	 inc	SI
	endwh
	mov	byte ptr [SI], NULL
endf

END
