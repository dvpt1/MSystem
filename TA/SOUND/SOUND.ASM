.MODEL SMALL

include msystem.mac

.CODE

;--- Включить звук
func	sound,<word tone,word time>,,,public
	in	al,61h		; port 61h, 8255 port B, read
	or	al,3
	out	61h,al		; port 61h, 8255 B - spkr, etc
	mov	al,0B6h
	out	43h,al		; port 43h, 8253 wrt timr mode
	mov	al,tone
	out	42h,al		; port 42h, 8253 timer 2 spkr
	mov	al,tone+1
	out	42h,al		; port 42h, 8253 timer 2 spkr
	for	CX 0 time
	for	BX 0 time
	endfor
	endfor
	in	al,61h		; port 61h, 8255 port B, read
	and	al,0FCh
	out	61h,al		; port 61h, 8255 B - spkr, etc
endf

END
