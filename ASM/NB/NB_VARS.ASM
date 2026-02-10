; NB_VARS.ASM
; 15.05.92
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include conio.mac

include nb.equ

.CODE

common	<word	parole	0>

common	<byte	box1	<<'        ',0>>>
common	<byte	box2	<<'────────',0>>>

common	<byte	nb_file	<<'nb.phn',0>>>
common	<word	handle	0>
common	<byte	nb_temp	<<'nb.$$$',0>>>

common	<byte	done	TRUE>
common	<word	rcount	0>
common	<word	R_cur	0>
common	<byte	Y_cur	0>
common	<word	rmark	0>

common	<label	recno	byte>
common	<byte	pname	<<50	dup(' ')>>>
common	<byte	phone	<<30	dup(' ')>>>
common	<byte	fax	<<30	dup(' ')>>>
common	<byte	cod	<<30	dup(' ')>>>
common	<byte	adres	<<75	dup(' ')>>>
common	<byte	note	<<70	dup(' ')>>>
;lrecno	= $ - recno

common	<word	key	<<lrecno dup(0)>>>

common	<byte	f_pname	<<'%C50',0>>>
common	<byte	f_phone	<<'%C30',0>>>
common	<byte	f_fax	<<'%C30',0>>>
common	<byte	f_cod	<<'%C30',0>>>
common	<byte	f_adres	<<'%C75',0>>>
common	<byte	f_note	<<'%C70',0>>>

common	<byte	f_s	<<'%S',0>>>
common	<byte	f_w5	<<'%W5',0>>>

common	<byte	t_pname <<'Имя',0>>>
common	<byte	t_phone <<'Телефон',0>>>
common	<byte	t_fax	<<'Факс',0>>>
common	<byte	t_cod	<<'Код',0>>>
common	<byte	t_adres	<<'Адрес',0>>>
common	<byte	t_note	<<'Примечание',0>>>

common	<byte	titl	<<'СПРАВОЧНИК',0>>>
common	<byte	w_ins	<<'Создаю  ',0>>>
common	<byte	w_del	<<'Удаляю  ',0>>>
common	<byte	w_inp	<<'Вводите ',0>>>
common	<byte	w_loc	<<'Ищу...  ',0>>>
common	<byte	w_exp	<<'Эксп-рую',0>>>
common	<byte	w_imp	<<'Имп-рую ',0>>>
common	<byte	w_move	<<'Двигаю  ',0>>>

common	<byte	fr_ins	<<'Создать?',0>>>
common	<byte	fr_del	<<'Удалить?',0>>>
common	<byte	fr_loc	<<'Искать: ',0>>>
common	<byte	fr_found <<'Увы нету',0>>>
common	<byte	fr_exp	<<'Эксп-ть?',0>>>
common	<byte	fr_imp	<<'Имп-ть? ',0>>>
common	<byte	fr_move	<<'Двигать?',0>>>
common	<byte	fr_exit	<<'Выйти?  ',0>>>

common	<word	p_loc	0>
common	<word	l_loc	0>

END
