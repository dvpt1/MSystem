; DISKINIT.ASM
.MODEL SMALL
include msystem.mac
include diskete.m
.CODE
;--- Процедура инициализации ---
func	diskinit,<byte drive>,,,public
; посылаем контролеру НГМД параметры инициализации
 out_fdc <07h>		; посылаем команду
 out_fdc <drive>	; номер накопителя
 wait_interrupt		; ожидаем прерывания от НГМД
endf
END
