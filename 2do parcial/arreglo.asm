.model small
.stack
.data
     arreglo db "h","o","l","a",0 ;delimitar el fin del arreglo
.code
      inicio:
       mov ax, @data
       mov ds, ax
       
       mov si, offset arreglo   ;apuntalar el arreglo a la posición donde incia el arreglo // copia la dirección de memoria del arreglo, no el contenido
       
       mostrar:
            mov al, [si]    ; ahora si movemos el contenido /crear un ciclo para que se repita el numero de veces que necesita el arreglo
            
            cmp al, 0
            je salir
            jmp imprimir
            
       salir:
            mov ah, 4ch 
            int 21h
            
       imprimir:             
            mov ah, 0Eh             ;opciones para imprimir
            int 10h
            
            inc si
            jmp mostrar 
                           
       end inicio