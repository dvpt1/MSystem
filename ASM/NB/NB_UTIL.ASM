; NB_EXP.ASM
; 15.05.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include io.mac
include string.mac
include exta.mac
include mbios.mac
include kbd.mac

include nb.equ
include nb.mac


.CODE
	 
func	export,<word InxCur>,<SI,DI>,,public
	sayxy < 0, 0,@ fr_exp,@ f_s>
	kbdread
	if$	<AL e CRKEY>
	 sayxy < 0, 0,@ w_exp,@ f_s>
	 mov SI, handle
	 faccess <@ nb_temp>,<DI>
	 fgobof <SI>
	 cycle
	  fread <SI,@ recno,lrecno>,<AX>
	  if$ <AX ne lrecno>
	   break
	  endif$
	  coder <FALSE,@ recno,lrecno,@ key,lrecno>
	  fwrite <DI,@ recno,lrecno>
	 continue
	 endcyc
	 fclose	<DI>
	 recseek <SI,InxCur,lrecno>
	endif$
endf

func	import,<word InxCur>,<SI,DI>,,public
	sayxy < 0, 0,@ fr_imp,@ f_s>
	kbdread
	if$	<AL e CRKEY>
	 sayxy < 0, 0,@ w_imp,@ f_s>
	 mov DI, handle
	 faccess <@ nb_temp>,<SI>
	 fgoeof <DI>
	 cycle
	  fread <SI,@ recno,lrecno>,<AX>
	  if$ <AX ne lrecno>
	   break
	  endif$
	  coder <TRUE,@ recno,lrecno,@ key,lrecno>
	  fwrite <DI,@ recno,lrecno>
	 continue
	 endcyc
	 fclose	<SI>
	 recseek <DI,InxCur,lrecno>
	 mov AX, 1
	else$
	 mov AX, 4
	endif$
endf	<word	AX>

END
