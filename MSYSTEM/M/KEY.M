.XLIST

;------ Читать символ с клавиатуры, если он там есть
mfunc	inkey,,,extrn

mextrn	<byte	key_AL,byte	key_AH>
mextrn	<byte	key_mouse>
mextrn	<byte	key_press>
mextrn	<byte	mouse_X,byte	mouse_Y>

.LIST
