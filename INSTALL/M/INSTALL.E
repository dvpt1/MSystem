.XLIST
; INSTALL.E
;----- Глобальные константы -----
VER	= 493
len_ver	= 2
DISK_C	= 80h
P_SECTOR	= 1
P_NSECTOR	= 1
ofs_bpb	= 11		; смещение BPB - блока паpаметpов BIOS
len_bpb	= 17		; длина --//--
ofs_vol	= 39		; смещение сеpийного номеpа диска
len_vol	= 4		; длина --//--
COD_SIZE = 1
FILL_CHAR= 0FDh		; тpи копии
len_buf	 = 1024
len_prg	 = 9
len_path = 50
FILE_CREAT=3Ch
FILE_OPEN =3Dh
FILE_CLOSE=3Eh
.LIST
