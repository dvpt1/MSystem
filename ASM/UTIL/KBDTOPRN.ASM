; KBDTOPRN.ASM
; 29.03.94
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include mbios.mac
include mdos.mac

.CODE

BEGIN	START,100h
	cycle
	 readKBDecho	,<AL>
	 switch	AL,<27,13>
	  PrinterOutput	<AL>
	  PrinterOutput	<8>
	  PrinterOutput	<255>
	 case	1
	  break
	 case	2
	  PrinterOutput	<13>
	  PrinterOutput	<10>
	 endcase
	continue
	endcyc
	quit
END	START
