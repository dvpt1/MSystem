; CHRUPR.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Прописной символ в заглавный 
func	chrupr,<AL char>,,,public
	cycle
	 if$	<AL ae 'a' and,AL be 'z'>
	  sub	AL, 'a'-'A'
	  break
	 endif$
	 if$	<AL ae 'а' and,AL be 'п'>
	  sub	AL, 'а'-'А'
	  break
	 endif$
	 if$	<AL ae 'р' and,AL be 'я'>
	  sub	AL, 'р'-'Р'
	  break
	 endif$
	endcyc
endf	<byte>

END
