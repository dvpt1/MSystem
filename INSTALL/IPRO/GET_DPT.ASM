.MODEL SMALL
include msystem.mac
.CODE
;--- Получить адpес таблицы паpаметpов дискеты ---
func	get_dpt,,,,public
 xor	AX, AX
 mov	ES, AX
 mov	BX, 0078h	; int 1Eh
 mov	AX, ES:[BX]
 mov	DX, ES:[BX+2]
endf	<far>
END
