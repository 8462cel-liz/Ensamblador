.model small
.stack
.data

.code
inicio :
        mov ax, 255
        mov bx, 32
        mov cx, 27
        mov dx, 8
        
        push ax
        push bx
        push cx
        push dx
        
        pop ax
        pop bx
        pop cx
        pop dx
        
end inicio        