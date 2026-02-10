; MEMWRITE.ASM
; 29.03.94
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include mdos.mac

.CODE

BEGIN	START,100h,BEG
file_name	db	'mem.tmp',0
BEG:
	CreateFile	<0,@ file_name>,<BX>
	WriteFile	<BX,1216-0100h,0B48h 0100h>
	CloseFile	<BX>
	quit
END	START
