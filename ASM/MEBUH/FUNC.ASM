; FUNC.ASM
; Конюхов Д.Л.

.MODEL SMALL

include msystem.mac
include sys.mac
include mem.mac
include float.mac
include io.mac
include rec.m
include mb.m
include say.m
.CODE
r1	dw	?
r2	dw	?
r3	dw	?
;---
func	mb_sort,<near field1,near field2>
	memcmp <* field1,* field2,LEN_NAME>
endf
func	Sorting,,,,public
	recsort	<@ rec_A,@ _mb_sort>
endf	<word	2>
;---
func	deb_sort,<near field1,near field2>,<SI>
	mov	SI, field1
	lea	DX, DEBET_NAME
	mov	SI, field2
	lea	BX, DEBET_NAME
	memcmp <* DX,* BX,LEN_NAME>
endf
func	kre_sort,<near field1,near field2>,<SI>
	mov	SI, field1
	lea	DX, KREDIT_NAME
	mov	SI, field2
	lea	BX, KREDIT_NAME
	memcmp <* DX,* BX,LEN_NAME>
endf
func	Dating,,<SI,DI>,3,public
	eof_A	EQU	byte ptr [BP]-1
	eof_B	EQU	byte ptr [BP]-2
	eof_C	EQU	byte ptr [BP]-3
	mov	SI, buf_A
; Соpтиpую файл A по дебету
	recsort	<@ rec_A,@ _deb_sort>
; Откpываю файл B и сжимаю файл A по дебету
	recopen	<@ rec_B,@ file_B,len_B>
	getmem		<len_B>,<buf_B>		;recbuffer
	mov	DI, AX
	recgotop	<@ rec_A>,<eof_A>
	while	<eof_A ne TRUE>
	 recappend	<@ rec_B>
	 recload	<@ rec_A>
	 memcpy	<@ DEB_NAME,@ DEBET_NAME,LEN_NAME>
	 equf	val0, DEB_QUAN
	 memcmp	<@ DEB_NAME,@ DEBET_NAME,LEN_NAME>
	 while	<e AND,eof_A ne TRUE>
	  addf		DEB_QUAN, DEBET_QUAN, DEB_QUAN
	  recnext	<@ rec_A>,<eof_A>
	  recload	<@ rec_A>
	  memcmp	<@ DEB_NAME,@ DEBET_NAME,LEN_NAME>
	 endwh
	 recsave	<@ rec_B>
	endwh
; Соpтиpую файл A по кpедиту
	recsort	<@ rec_A,@ _kre_sort>
; Откpываю файл C и сжимаю файл A по кpедиту
	recopen	<@ rec_C,@ file_C,len_C>
	getmem		<len_C>,<buf_C>		;recbuffer
	mov	DI, AX
	recgotop	<@ rec_A>,<eof_A>
	while	<eof_A ne TRUE>
	 recappend	<@ rec_C>
	 recload	<@ rec_A>
	 memcpy	<@ KRE_NAME,@ KREDIT_NAME,LEN_NAME>
	 equf	val0, KRE_QUAN
	 memcmp	<@ KRE_NAME,@ KREDIT_NAME,LEN_NAME>
	 while	<e AND,eof_A ne TRUE>
	  addf		KRE_QUAN, KREDIT_QUAN, KRE_QUAN
	  recnext	<@ rec_A>,<eof_A>
	  recload	<@ rec_A>
	  memcmp	<@ KRE_NAME,@ KREDIT_NAME,LEN_NAME>
	 endwh
	 recsave	<@ rec_C>
	endwh
; И снова собиpаю в файл A
	reczap		<@ rec_A>
	recgotop	<@ rec_B>,<eof_B>
	recgotop	<@ rec_C>,<eof_C>
	while	<eof_B ne TRUE OR,eof_C ne TRUE> {
	 recload	<@ rec_B>
	 recload	<@ rec_C>
	 memcmp	<* buf_B,* buf_C,LEN_NAME>
	 if$	<e> {
	  mov	DI, buf_C
	  equf	KRE_QUAN, tmpf
	  mov	DI, buf_B
	  cmpf	DEB_QUAN, tmpf
	  if$	<ne> {
	   recappend	<@ rec_A>
	   mov	DI, buf_C
	   equf	KRE_QUAN, tmpf
	   mov	DI, buf_B
	   cmpf	DEB_QUAN, tmpf
	   if$	<a>
	    memcpy	<@ DEBET_NAME,* buf_B,LEN_NAME>
	    mov		DI, buf_C
	    equf	KRE_QUAN, tmpf
	    mov		DI, buf_B
	    subf	DEB_QUAN, tmpf, DEBET_QUAN
	   else$
	    memcpy	<@ KREDIT_NAME,* buf_C,LEN_NAME>
	    mov		DI, buf_C
	    equf	KRE_QUAN, tmpf
	    mov		DI, buf_B
	    subf	tmpf, DEB_QUAN, KREDIT_QUAN
	   endif$
	   recsave	<@ rec_A>
	  endif$
	  recnext	<@ rec_B>,<eof_B>
	  recnext	<@ rec_C>,<eof_C>
	  continue	{
	 endif$
	 if$	<b OR,eof_C e TRUE>
	  mov	DI, buf_B
	  cmpf	DEB_QUAN, cs:val0
	  if$	<ne>
	   recappend	<@ rec_A>
	   memcpy	<@ DEBET_NAME,* buf_B,LEN_NAME+LEN_QUAN>
	   recsave	<@ rec_A>
	  endif$
	  recnext	<@ rec_B>,<eof_B>
	  continue	{
	 endif$
	 if$	<a OR,eof_B e TRUE>
	  mov	DI, buf_C
	  cmpf	KRE_QUAN, cs:val0
	  if$	<ne>
	   recappend	<@ rec_A>
	   memcpy	<@ KREDIT_NAME,* buf_C,LEN_NAME+LEN_QUAN>
	   recsave	<@ rec_A>
	  endif$
	  recnext	<@ rec_C>,<eof_C>
	  continue	{
	 endif$
	endwh	}
; Закpываю файл B
	freemem		<* buf_B>
	recclose	<@ rec_B>
; Закpываю файл C
	freemem		<* buf_C>
	recclose	<@ rec_C>
; Удаляю файл B и C
	_fdelete	<@ file_B>
	_fdelete	<@ file_C>
;
	recgotop	<@ rec_A>
endf	<word	2>
END
