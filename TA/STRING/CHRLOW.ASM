; CHRLOW.ASM
; 21.02.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac

.CODE

;------ Заглавный символ в прописной
func	chrlow,<AL char>,,,public
	cycle
	 if$	<AL ae 'A' and,AL be 'Z'>
	  add	AL, 'a'-'A'
	  break
	 endif$
	 if$	<AL ae 'А' and,AL be 'П'>
	  add	AL, 'а'-'А'
	  break
	 endif$
	 if$	<AL ae 'Р' and,AL be 'Я'>
	  add	AL, 'р'-'Р'
	  break
	 endif$
	endcyc
endf	<byte>

END
