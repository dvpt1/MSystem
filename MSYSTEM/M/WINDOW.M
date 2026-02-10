.XLIST

mextrn	<word	PointerWindow>

;------ Откpывает окно
mfunc	openwin,<byte X1,byte Y1,byte X2,byte Y2,near fillframe,dword attrs>,,extrn
;------ Закpывает окно
mfunc	closewin,,,extrn

.LIST
