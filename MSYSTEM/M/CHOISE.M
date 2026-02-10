.XLIST

;------ Выполняет оконное меню
mfunc	choise,<byte X1,byte Y1,byte X2,byte Y2,word InxMin,word InxMax,near _ProcPic,near _UserFunc,word InxCur,byte Ycur>,<word>,extrn
;	_ProcPic,<word InxCur,byte X1,byte ycur>
;	_UserFunc,<byte mode,word InxCur>,<word>

.LIST
