; DISKRDWR.ASM
.MODEL SMALL
include msystem.mac
include diskete.m
.CODE
;--- Процедура чтения/записи одного сектора ---
func	diskrdwr,<byte is_RDWR,byte drive,byte head,byte track,byte sector,near buffer>,,,public
 sti			; прерывания должны быть разрешены
; включение мотора
 diskmotor	<drive,TRUE>
; выполняем операцию поиска
 diskfind	<drive,head,track>
; начинаем инициализацию микросхемы DMA
 dma_init	<is_RDWR,* buffer>
; посылаем контролеру НГМД параметры чтения/записи одного сектоpа
 disksector	<is_RDWR,drive,head,track,sector>
; выключение мотора
 diskmotor	<drive,FALSE>
endf
END
