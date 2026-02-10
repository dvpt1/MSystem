; SETVECT.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	mdos.mac

.CODE

;------	Установить новый адрес вектора
func	setvect,<AL vector,far newvector>,<DS>,,public
	setvector <** newvector,AL>
endf

END
