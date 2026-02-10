; GETVECT.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mdos.mac

.CODE

;------	Дать адрес вектора
func	getvect,<AL vector>,,,public
	getvector <AL>,<BX ES>
endf	<far BX ES>

END
