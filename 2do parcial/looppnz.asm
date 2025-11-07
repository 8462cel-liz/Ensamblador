.model small
.stack
.data
   suma db ?
   arreglo db 11,8, 7, 1, 2, 8
   ele= ($-arreglo)
   
.code 

inicio:
    mov ax, @data
    mov ds, ax
    
    mov ax, 0
    mov cx, ele
    
L0: 
    add al, arreglo [si]
    mov bl, arreglo[si]
    inc si
    sub bl, 2     ;sub es substraer o restar
    
    loopnz L0 
    
    mov suma, al
    mov ah,4ch
    int 21h     
    
    
end inicio    