.model small
.stack
.data
    mnsj1 db 13,10, 'el valor de la resistencia supero el limite, cambiar resistencia$'
    mensj2 db 13,10, 'el valor de la resistencia se encuentra  dentro del limite$'
    

.code

    inicio:
       mov ax, @data
       mov ds, ax
       
       mov ax, 14h  ;20
       mov bx, 16h   ;7
       
       cmp ax,bx 
       jge mayorigual
       jl esmenor
       
       mayorigual:
       lea dx, mnsj1
       call imprimir 
       jmp finalizar
       
       esmenor:
       lea dx,mensj2
       call imprimir
       jmp finalizar
       
       imprimir:
       mov ah,9h
       int 21h
       ret
       
       finalizar:
       mov ah, 4ch
       int 21h



end inicio