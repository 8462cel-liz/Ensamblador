.model small
.stack
.data
   mensajito db 10,13, 'olaaaa como tas$'  
.code:

    inicio:
    
        mov ax, @data 
        mov ds, ax
        
        mov cx, 03      ;numero de repeticion creadas
    
    inicioloop:
        mov dx, offset mensajito
    
        call imprimir
        loop inicioloop
    
        jmp finalizar
    
    imprimir:
        mov ah, 09h
        int 21h
        ret
        
    finalizar:
    mov ah, 4ch
    int 21h
     
     end inicio    