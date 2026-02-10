.XLIST

;------ Инициализирует псевдо-генератор случайных чисел
mfunc	randomize,,,extrn
;------ Собственно псевдо-генератор случайных чисел
mfunc	random,<AX MaxRandom>,<word>,extrn

;------ Шифровать/Дешифровать
mfunc	coder,<byte cip,near ciphing,word count,near keyword,word kount>,,extrn
;------ Тусовать ключи Шифровки/Дешифровки
mfunc	codkey,<near keyword,word kount>,<word>,extrn

;------	Писать запись в COM файл
mfunc	comsave,<near buf,word lenbuf>,,extrn
;------	Сохpанить участок памяти
mfunc	memsave,<near mem_beg,near mem_end>,,extrn
;------	Шифpовать/Дешифpовать участок памяти
mfunc	memcoder,<byte cip,near mem_beg,near mem_end>,,extrn

.LIST
