.model small
.stack
.data
.code
inicio:
      mov ax,@data
      mov dx,ax
      
      
      mov ah,09h
      mov al,'*'
      mov bh,1h     ;este tiene que coincidir con el numero del registro "al"
      mov bl,01dh 
      
      mov cx,6h
      int 10h
      
      mov ah,05h
      mov al,1         ;este registro 
      int 10h
      
      mov ah,4ch
      int 21h
      
      end inicio

