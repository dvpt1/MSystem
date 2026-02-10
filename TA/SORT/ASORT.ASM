; ASORT.ASM
; 21.10.91	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include sys.mac
include	mem.mac
include	mmacros.mac

;	_fcmp
$define	__SI	SI
mfunc	_SI,<near arr1,near arr2>
;	- сравнить -
;	if$	<b>
;	 CLC_TRUE
;	else$
;	 STC_FALSE
;	endif$
;endf
;
mfunc	sort,<word InxMin,word InxMax,near array,word lenarr>

.CODE

;------	Сортировка массива [0..InxMax-1]
func	asort,<word InxMin,word InxMax,near array,word lenarr,near _fcmp>,<SI,DI>,,public
	mov	SI, _fcmp
	getmem	<lenarr>,<DI>
	sort	<InxMin,InxMax,* array,lenarr>
	freemem	<* DI>
endf
;
func	sort,<word InxMin,word InxMax,near array,word lenarr>,,4
	iw	EQU	word ptr [BP]-2
	jw	EQU	word ptr [BP]-4
	mov	AX, InxMin
	mov	iw, AX
	mov	DX, InxMax
	mov	jw, DX
	add	AX, DX
	shr	AX, 1
	mindex	AX, AX, lenarr
	add	AX, array
	memcpy	<* DI,* AX,lenarr>
	repeat
	 goto	@M1
	 repeat
	  inc	iw
	  @M1:
	  mindex AX, iw, lenarr
	  add	AX, array
	  _SI	<* AX,* DI>
	 until	<c>
	 goto	@M2
	 repeat
	  dec	jw
	  @M2:
	  mindex AX, jw, lenarr
	  add	AX, array
	  _SI	<* DI,* AX>
	 until	<c>
	 if$	<<<AX iw> be jw>>
	  mindex BX, AX, lenarr
	  add	BX, array
	  mindex AX, jw, lenarr
	  add	AX, array
	  memxchg <* BX,* AX,lenarr>
	  inc	iw
	  inc	jw
	 endif$
	until	<<<AX iw> a jw>>
	if$	<<<DX InxMin> b <CX jw>>>
	 sort	<DX,CX,* array,lenarr>
	endif$
	if$	<<<DX iw> b <CX InxMax>>>
	 sort	<DX,CX,* array,lenarr>
	endif$
endf

END
