; 21.10.91
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac

.CODE

begin	START,100h,BEG
s	db	0
BEG:
	while	<BX ne 0>
	switch	AL,<1,<2,3,4>,5>
		break
	case	1
		mov CX,1
	case	2
		mov CX,2
	case	3
		mov CX,3
	endcase
	if$	<AH e 10>
		break
	else$
		continue
	endif$
	endwh

	int	20h

end	START
