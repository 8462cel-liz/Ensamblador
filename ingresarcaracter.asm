.model small
.stack
.data
    mensj1 db 10,13, 'ingrese un caracter por favor$' 
    mensj2 db 10,13, 'ingrese un segundo caracter por favor$' 
    num1 db 10,13
    num2 db 10,13      
    res db 10,13
.code

    inicio:
        mov ax, @data
        mov ds, ax
        
        mov ah, 9h
        lea dx, mensj1
        int 21h 
                       ;mandar mensaje hasta aqui (linea 08-13)
        
                                     
        mov ah, 01              ;se lee el mensaje (linea 16-17)
        int 21h
                         ;interrumpe el mensaje  
        
        ;<<<<<<<<< SEGUNDO MENSAJE>>>>>>>>>>>>>
        
        mov ah, 9h
        lea dx, mensj2
        int 21h                                    ;TAREA SUMAR LOS DOS VALORES
        
        mov ah, 01              
        int 21h
         
        mov ah, 4ch             
        int 21h 
        ;<<<<<<<<<<FIN SEGUNDO MENSAJE>>>>>>>>>>    
        
         
    end inicio    