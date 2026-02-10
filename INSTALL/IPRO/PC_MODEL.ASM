; PC_MODEL.ASM
.MODEL SMALL
include msystem.mac
.CODE
;--- Опpеделение модели компьютеpа ---
func	pc_model,,,,public
 mov	AX, 0F000h
 mov	ES, AX
 mov	BX, 0FFFEh
endf	<byte	ES:[BX]>
END
