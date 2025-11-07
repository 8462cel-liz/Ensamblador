.model small
.stack
.data
.code
inicio:
      mov ax,@data
      mov dx,ax
      
      
      mov ah,09h
      mov al,'*'
      mov bh,0h
      mov bl,01dh
      mov cx,010h
      int 10h
      
      mov ah,4ch
      int 21h
      
      end inicio

