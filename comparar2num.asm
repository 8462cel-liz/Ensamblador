.model small
.stack
.data    
        menj1 db 13,10, 'ES MAYOR$'            ;MENSAJES
        mensj2 db 13,10, 'ES MENOR QUE$'
        mensj3 db 13,10, 'ES IGUAL$'
.code    
     inicio:
        mov ax, @data  
        mov ds, ax     ;---> deja vacio el espacio ax y se lo arroja a ds
        
        mov ax, 5h  ;h por el numero hexadecimal
        mov bx, 31h   ;se asigna el espacio a bx (ax esta ocupado por 5h)
        
        cmp ax,bx     ;comparar
        jg esmayor
        jl esmenor
        je esigual
        
        esmayor: 
            
        lea dx, menj1 
         call imprimir
         jmp finalizar   
            
        esmenor:
         lea dx, mensj2
          call imprimir
         jmp finalizar
         
        esigual:
        lea dx, mensj3
        call imprimir
         jmp finalizar 
         
        imprimir:
        mov ah, 9h
        int 21h
        ret
        
        finalizar:
        mov ah, 4ch
        int 21h     
        
     endinicio:
