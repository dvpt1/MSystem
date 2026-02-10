; TMTOS.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include mmacros.mac
include stov.mac

.CODE

;------	Преобразует переменную типа время (time cc:mm:ss) в string
func	tmtos,<word val,near string>,<SI>,,public
	mov	SI, string
	mov	DX, val
	mov	CL, 11
	shr	DX, CL
	wtos	<DX,* SI,2>
	mov	byte ptr [SI]+2, ':'
	mov	DX, val
	mov	CL, 5
	shr	DX, CL
	and	DX, 0000000000111111b
	add	SI, 3
	wtos	<DX,* SI,2>
	mov	byte ptr [SI]+2, ':'
	mov	DX, val
	and	DX, 0000000000011111b
	shl	DX, 1
	add	SI, 3
	wtos	<DX,* SI,2>
	mov	SI, string
	mov	AH, '0'
	while	<<<AL [SI]> ne 0>>
	 if$	<AL e ' '>
	  mov	[SI], AH
	 endif$
	 inc	SI	
	enddo
endf

END
