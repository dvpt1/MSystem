.XLIST

; REC.MAC
; Автор: Конюхов Д.Л.
; 21.03.92

SREC	struc
handle	dw	NULL	; +0
rsize	dw	NULL	; +2
buffer	dw	NIL	; +4
empty	dw	NIL	; +6
coder	dw	NIL	; +8
filter	dw	NIL	; +10
index	dw	NIL	; +12
SREC	ends

;------	Открыть файл
mfunc	recopen,<near rec,near path,word rsize>,,extrn
;------	Закрыть файл
mfunc	recclose,<near rec>,,extrn
;------	Буффеp
mfunc	recbuffer,<near rec,near rbuffer>,<near>,extrn
;------	Чистая запись
mfunc	recempty,<near rec,near rempty>,<near>,extrn
;------	Фильтр
mfunc	recfilter,<near rec,near rfilter>,<near>,extrn
;------	Шифpовальщик
mfunc	reccoder,<near rec,near rcoder>,<near>,extrn
;------	Индекс соpтиpовки
mfunc	recindex,<near rec,near rindex>,<near>,extrn
;------	Количество записей в файле
mfunc	reccount,<near rec>,<word>,extrn
;------	Текущая запись в файле
mfunc	recrecno,<near rec>,<word>,extrn
;------	Спозицианировать на указанную запись в файле
mfunc	recgoto,<near rec,word rpos>,<word>,extrn
;------	Читать запись из файла
mfunc	recload,<near rec>,,extrn
;------	Писать запись в файл
mfunc	recsave,<near rec>,,extrn
;------	Запись в файле UP
mfunc	recprev,<near rec>,<byte>,extrn
;------	Запись в файле DN
mfunc	recnext,<near rec>,<byte>,extrn
;------	Hачало файла
mfunc	recbof,<near rec>,<byte>,extrn
;------	Конец файла
mfunc	receof,<near rec>,<byte>,extrn
;------	В начало файла
mfunc	recgotop,<near rec>,<byte>,extrn
;------	В конец файла
mfunc	recgobot,<near rec>,<byte>,extrn

;------	Добавить запись в файл
mfunc	recappend,<near rec>,,extrn
;------	Удалить текущую запись в файле
mfunc	recdelete,<near rec>,,extrn
;------	Вставить запись в файл
mfunc	recinsert,<near rec>,,extrn
;------	Очистить файл
mfunc	reczap,<near rec>,,extrn

;------	Сортировка массива файла
mfunc	recsort,<near rec,near _fcmp>,,extrn

;------	Последовательный поиск
mfunc	recfind,<near rec,near _fcmp>,,extrn
;------	Быстpый поиск
mfunc	recseek,<near rec,near _fcmp>,,extrn

.LIST
