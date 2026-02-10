.XLIST

mextrn	<word	CountMenu,word PointerMenu>
;------ Рисует строку меню в заданных коорд. курсора
mfunc	menufrom,<byte X,byte Y,near prmt,byte isnot>,,extrn
;------ Интерактивный выбор элемента списка меню
mfunc	menuto,<word opzi,near _UserFunc>,<word>,extrn
;	_UserFunc,<byte mode,word opzi,near pntmenu>,<word>
.LIST
