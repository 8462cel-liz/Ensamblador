.model small
.stack
.data

arreglo db 1, 5, 8, 3, 0   

.code
     
 inicio:
    mov ax, @data
    mov ds, ax 

    mov si, offset arreglo
                       
mostrar:                       
    mov al, [si]        ; Carga el valor del arreglo
    cmp al, 0 
    je salir             ; Si es 0, termina

    add al, 30h          ; Convierte el número a su equivalente ASCII
    
    mov ah, 0Eh          ; Funcion para imprimir un carácter (modo texto)
    int 10h

    inc si
    jmp mostrar 

salir: 
    mov ah, 4ch
    int 21h  
    
  end inicio  
        