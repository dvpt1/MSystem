.XLIST

mextrn	<word	CountRead>
mextrn	<word	PointerRead>
mextrn	<byte	isins>
mextrn	<byte	isdata>
;------ Показывает переменную в тек.поз. экрана и добавляет ее в список ждущих GETов
mfunc	get,<near value,near format>,,extrn
;------ Показывает переменную в указ.поз. экрана и добавляет ее в список ждущих GETов
mfunc	getxy,<byte X,byte Y,near value,near format>,,extrn
;------ Включает редактирование текущих GETов
mfunc	read,<word curget,near _UserFunc>,<word>,extrn
;	_UserFunc,<byte mode,word curget,near pntget>,<word>

.LIST
