; FILES.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include mdos.mac

;	_fmem
$define	__SI	SI
mfunc	_SI,<word index>
;	mov	AX, index
;	dec	AX
;	mindex	AX, AX, lendta
;	memcpy	<@ dta,* AX,lendta>
;endf

.CODE

;------	Поиск файлов
func	files,<word count,CX attr,near path,near _fmem>,<SI>,,public
	mov	SI, _fmem
	findfirst <CX,* path>
	while	<nc>
	 inc	word ptr count
	 _SI	<count>
	 findnext
	endwh
endf	<word count>

END
