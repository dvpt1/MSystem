; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac

.CODE

begin	START,100h,BEG

fint	int_08h,<DS,ES,SI,DI,AX,BX,CX,DX>

;	call	_main

endi

BEG:

	int	20h

end	START
