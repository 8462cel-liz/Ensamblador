.model small
.stack
.data   
        suma db ?
        arreglo db 11,8,7,1,2,8
        ele=($-arreglo) ;sirve para guardar en el "ele" (vafiable) el numero de elementos del arreglo
.code 
    
    inicio: 
    mov ax,@data
    mov ds,ax
    
    mov al,0  
    mov cx, ele     ;movimiento de los guardado en ele en el registro del contador cx
    lea si, arreglo  
    
    repetir:
    
    add al, arreglo [si]        ;add: suma
    inc si ;"inc sirve para el incremento
    
    loop repetir 
    
    mov suma, al          ;mueve suma a "al" para inicializar en 0
    hlt        ;aborta y termina
    end inicio
    
    