; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include stov.mac
include math.mac

.CODE

begin	START,100h,BEG,L
dv1	dd 1000000
dv2	dd 100000
dv3	dd 343
s	db 24 dup(0)
BEG:
;	add32	<word ptr dv1+2>,<word ptr dv1>,<word ptr dv2+2>,<word ptr dv2>,<word ptr dv1>,<word ptr dv1+2>
;	sub32	<word ptr dv1+2>,<word ptr dv1>,<word ptr dv2+2>,<word ptr dv2>,<word ptr dv1>,<word ptr dv1+2>
;	mul32	<dv1,dv3>,<dv1>
	div32	<dv1,dv2>,<dv1>
	dtos	<dv1,@ s,0Ah>
	cputs	<@ s>
	halt	<1>

end	START
