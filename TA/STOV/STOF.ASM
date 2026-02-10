; STOF.ASM
; 23.11.93
; Автор: Конюхов Д.Л.

.MODEL SMALL
include	msystem.mac
include	float.mac
include	string.mac

.CODE
val10	dq	10.0
;------	Преобразует string в float
func	stof,<near string>,<SI,DI>,26,public
	znak	EQU	[BP]-2
	delc	EQU	[BP]-10
	zelc	EQU	[BP]-18
	valf	EQU	[BP]-26
	mov	byte ptr znak, 0		;znak=0;
	mov	word ptr zelc+6,0		;zelc=0.0;
	mov	word ptr zelc+4,0
	mov	word ptr zelc+2,0
	mov	word ptr zelc,0
	mov	word ptr delc+6,0		;delc=0.0;
	mov	word ptr delc+4,0
	mov	word ptr delc+2,0
	mov	word ptr delc,0
	mov	SI, string
	while	<<<AL [SI]> ne NULL>>		;while (s[i] ne 0) {
	 if$	<AL e '.'>			; if (s[i] == 46) break;
	  break
	 endif$
	 if$	<AL e '-'>			; if (s[i] == 45) znak=1;
	  mov	byte ptr znak, 1
	 endif$
	 if$	<AL ae '0' AND,AL be '9'>	; if (s[i]>=48 & s[i]<=57) zelc=zelc*10+(s[i]-48);
	  FLD	qword ptr zelc
	  FMUL	qword ptr cs:val10
	  cbw	
	  add	AX, -48
	  cwd	
	  push	DX
	  push	AX
	  push	BP
	  mov	BP, SP
	  FILD	dword ptr [BP+2]
	  pop	BP
	  FWAIT	
	  add	SP, 4
	  FADD	
	  FSTP	qword ptr zelc
	  FWAIT	
	 endif$
	 inc	SI
	endwh
	if$	<AL e '.'>		; if (s[i] == 46)
	 mov	SI, string
	 strlen	<* SI>,<BX>
	 add	SI, BX
	 dec	SI
	 while	<<<AL [SI]> ne NULL>>		;while (s[i] ne 0) {
	  if$	<AL e '.'>			; if (s[i] == 46) break;
	   break
	  endif$
	  if$	<AL ae '0' AND,AL be '9'>	;  if (s[i]>=48 & s[i]<=57) delc=(delc+(s[i]-48))/10;
	   cbw	
	   add	AX, -48
	   cwd	
	   push	DX
	   push	AX
	   push	BP
	   mov	BP, SP
	   FILD	dword ptr [BP+2]
	   pop	BP
	   FWAIT	
	   add	SP, 4
	   FADD	qword ptr delc
	   FDIV	qword ptr cs:val10
	   FSTP	qword ptr delc
	   FWAIT	
	  endif$
	  dec	SI
	 endwh
	endif$
	addf	<zelc>,<delc>,<valf>		;valf=zelc+delc;
	if$	<<<AL znak> e 1>>		;if (znak == 1) valf=(-1)*valf;
	 chsf	<valf>,<valf>
	endif$
endf	<qword	valf>
END
