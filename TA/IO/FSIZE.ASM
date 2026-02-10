; FSIZE.ASM
; 21.03.92
; Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	io.mac

.CODE

;------	Определить длину файла в (DX * 65536) + AX - байт
func	fsize,<BX handle>,<SI,DI>,,public
	frecno	<BX>,<DI SI>	; Запомнить текущую запись
	if$	<nc>		; Переход если ошибкa
        	fgoeof	<BX>	; Смещение в байтах Offset относ. конца файла
		push	DX	; Запомнить длину файла
		push	AX
		fseek	<BX,SI DI>	; Вспомнить текущую запись
		pop	AX		; Вспомнить длину файла
		pop	DX
	endif$
endf	<dword>

END
