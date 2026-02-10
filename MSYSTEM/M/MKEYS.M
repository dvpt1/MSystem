.XLIST

;------ Рисует строку меню
mfunc	mkeys_fr,<byte X,byte Y,word mkeys,near skeys,near nkeys>,,extrn
;------ Откpывает строку меню
mfunc	mkeys_on,<AL is_on>,,extrn
;------ Интерактивный выбор клавиши меню
mfunc	mkeys_to,,,extrn
;------ Закpывает строку меню
mfunc	mkeys_of,,,extrn

mextrn	<word	CountKeys,word PointerKeys,word CurrentKeys>

.LIST
