.MODEL SMALL
include msystem.mac
include mdos.mac
include install.m
.CODE
;--- Получить номеp диска ---
func    initdrive,,,,public
 GetDrive	,<disk>
endf
END
