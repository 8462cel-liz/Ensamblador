.model small
.stack
.data
    mensj1 db 10,13, 'ingrese un digito por favor: $' 
    mensj2 db 10,13, 'ingrese un segundo digito por favor: $' 
    mensj_res db 10,13, 'La suma es: $'
    
    ; Variable para guardar el primer dígito
    num1 db ? 
    
    ; Variable para guardar el resultado (el 10 y 13 son para el salto de línea)
    res db 10,13, '0', '$' 
    
.code

    inicio:
        mov ax, @data
        mov ds, ax  
        
        mov cx, 3      ;carga en el registro cx en numero de veces que se va a repetir el ciclo
        repetir:
        
        
        ; 1. IMPRIMIR Y LEER PRIMER DÍGITO
        mov ah, 9h
        lea dx, mensj1
        int 21h 
        
        mov ah, 01              ; Función para leer un caracter
        int 21h                 ; El dígito ASCII está ahora en AL
        
        ; GUARDAR PRIMER DÍGITO
        mov num1, al            ; Guarda el carácter ASCII del primer dígito en 'num1'
        
        ; 2. IMPRIMIR Y LEER SEGUNDO DÍGITO
        mov ah, 9h
        lea dx, mensj2
        int 21h
        
        mov ah, 01              ; Función para leer un caracter
        int 21h                 ; El dígito ASCII del segundo dígito está en AL
        
        ; 3. REALIZAR LA SUMA
        ; AL tiene el segundo dígito (ASCII)
        ; AH es el registro que usaremos para la suma
        
        mov ah, num1            ; Mueve el primer dígito (ASCII) de 'num1' a AH
        
        ; CONVERSIÓN DE ASCII A NÚMERO
        ; Restamos 30h (o 48 decimal) para obtener el valor numérico del carácter
        sub al, '0'             ; Convierte el segundo dígito (en AL) a su valor numérico
        sub ah, '0'             ; Convierte el primer dígito (en AH) a su valor numérico
        
        ; SUMA
        add al, ah              ; Suma: (valor_numérico_2) + (valor_numérico_1). El resultado está en AL
        
        ; 4. CONVERSIÓN DE NÚMERO A ASCII PARA MOSTRAR
        ; Sumamos 30h (o 48 decimal) para convertir el resultado numérico de nuevo a ASCII
        add al, '0'             ; Convierte el resultado numérico (en AL) de nuevo a ASCII
        
        ; 5. GUARDAR Y MOSTRAR EL RESULTADO
        mov res + 2, al         ; Guarda el carácter ASCII del resultado en la posición correcta de 'res'
                                ; (La posición 2 es después del 10,13)
        
        ; Mostrar el mensaje "La suma es: "
        mov ah, 9h
        lea dx, mensj_res
        int 21h
        
        ; Mostrar el resultado (el dígito simple)
        mov ah, 9h
        lea dx, res + 2         ; Muestra solo el dígito del resultado
        int 21h   
        
        loop repetir    ;termina la función de repetir  
        
        
        ; Salir del programa   

        mov ah, 4ch           ;4ch va fuera del ciclo repetir
        int 21h
        
    end inicio



