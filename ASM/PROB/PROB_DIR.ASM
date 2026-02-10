; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include dir.mac
include conio.mac
include stov.mac

.CODE

begin	START,100h,BEG,L
s	db 67 dup(0)
BEG:
	getdir	<@ s>
	cputs	<@ s>
	halt	<1>

end	START
