; INIT.ASM
; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include error.mac
include sys.mac
include conio.mac
include mouse.mac
include cursor.m

.CODE

;
func	open,<word sizecom>,,,public
	vectors
	initcon
	release	<* sizecom,0>
	initsys
	initmouse
	mousewin <cs:ScrnMinX,cs:ScrnMinY,cs:ScrnMaxX,cs:ScrnMaxY>
	cursor_off
	mouse_on
endf
;
func	close,,,,public
	mouse_off
	cursor_on
	halt	<1>
endf

END
