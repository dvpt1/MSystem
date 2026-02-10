; FUNC.ASM
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include conio.mac
include mouse.mac
include mem.mac
include kbd.mac
include math.mac
include cursor.m
include window.m
include color.m
include rec.m
include say.m
include read.m
include key.m
include mdg.m
.CODE
func	mdg_sort,<near field1,near field2>
	memcmp <* field1,* field2,LEN_NUMBER>
endf
func	Sorting,,,,public
	recsort	<@ rec_A,@ _mdg_sort>
endf	<word	2>
END
