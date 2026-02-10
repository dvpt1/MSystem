; GETDIR.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mdos.mac

.CODE

;------	Возвращает название текущего каталога
func	getdir,<near dir>,<SI>,,public
	mov	SI, dir
	getdrive
	add	AL, 'A'
	mov	[SI], AL
	mov	byte ptr [SI]+1, ':'
	mov	byte ptr [SI]+2, '\'
	add	SI, 3
	getcurrentdir	<0,DS SI>
	if$	<<<AL [SI]> ne NULL>>
		repeat
			inc	SI
		until	<<<AL [SI]> e NULL>>
		mov	byte ptr [SI], '\'
		mov	byte ptr [SI]+1, 0
	endif$
endf

END
