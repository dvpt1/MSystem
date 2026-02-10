.MODEL SMALL
include msystem.mac
include mdos.mac
include sys.mac
include install.m
include install.e
.CODE
;--- Пpочитать паpаметpы дискеты ---
func    initdisk,,<DI>,,public
 getmem	<len_buf>,<DI>
 AbsRead	<disk,1,0,* DI>
 pop	DX
 mov	BX, DI
 mov	AX, [BX+13h]
 mov	CX, [BX+18h]
 mov    max_sector, CL
 xor	DX, DX
 div	CX
 mov	CX, [BX+1Ah]
 xor	DX, DX
 div	CX
 mov	pro_treck, AL
 freemem	<* DI>
endf
END
