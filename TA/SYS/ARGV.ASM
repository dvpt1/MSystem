; ARGV.ASM
; 18.03.92	Автор: Конюхов Д.Л.

.MODEL SMALL

include	msystem.mac
include	sys.mac

.CODE

;------ Параметр
func	argv,<word narg,near sarg>,<SI,DI>,,public
	mov	AX, cs:PSPSeg
	mov	ES, AX
	xor	AX, AX
	mov	DI, 81h
	mov	SI, sarg
	mov	CX, narg
	mov	DH, FALSE
	while	<<<DL ES:[DI]> ne NULL and>,DL ne 0Dh>
		if$	<DL e ' '>
			if$	<DH e TRUE>
				mov	DH, FALSE
			endif$
		else$
			if$	<DH e FALSE>
				mov	DH, TRUE
				inc	AX
				if$	<AX e CX>
					while	<<<DL ES:[DI]> ne NULL and>,DL ne 0Dh and,DL ne ' '>
						mov	[SI], DL
						inc	SI
						inc	DI
					endwh
				break
				endif$
			endif$
		endif$
		inc	DI
	endwh
	mov	byte ptr [SI], 0
endf

END
