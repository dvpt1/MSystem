; PATHEXEC.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include sys.mac

.CODE

;------ Вернуть имя файла и путь загрузки из Env
func	pathexec,<near PathName>,<SI,DI>,,public
	mov	AX, cs:EnvSeg
	mov	ES, AX
	xor	SI, SI
	while	<<<AX ES:[SI]> ne 0>>
		inc	SI
	endwh
	add	SI, 4
	mov	DI, PathName
	repeat
		mov	AL, ES:[SI]
		mov	[DI], AL
		inc	DI
		inc	SI
	until	<AL e 0>
endf

END
