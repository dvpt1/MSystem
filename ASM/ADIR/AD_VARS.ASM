; AD_VARS.ASM
; 15.05.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac

.CODE

common	<byte	mould	<<'*.*',0>>>
common	<word	count	0>
common	<word	p_path	NIL>
common	<word	p_dir	NIL>
common	<dword	total	0>

common	<byte	f_s	<<'%S',0>>>

common	<label	sdta	byte>
; DTA structure
; DTA	struc			; Смещение
dreserv	db	15h dup(?)	; +00h	Резервируется
dattr	db	?		; +15h	Атрибут
dtime	dw	?		; +16h	Время создания/модификации
ddate	dw	?		; +18h	Дата создания/модификации
dsize	dd	?		; +1Ah	Размер
dname	db	0Dh dup(?)	; +1Eh	ASCIIZ имя
; DTA	ends

common	<byte	done	TRUE>

END
