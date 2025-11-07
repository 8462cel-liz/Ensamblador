S.MODEL SMALL
.STACK 64h  ; Una pila pequeña es suficiente

.DATA
    ; Arreglo de origen con 2 valores (DW = Define Word = 16 bits)
    ARRAY_1    DW 1111h, 2222h
    
    ; Arreglo de destino, 2 espacios sin defunir
    ARRAY_2    DW 2 DUP(?)       ;DW 2 DUP(?) significa "reserva 2 espacios (DW) pero no me importa qué contienen (?)"

.CODE
INICIO:
    ; --- Configuración Inicial ---
    ; Apuntar el registro de datos (DS) a nuestro segmento .DATA
    MOV AX, @DATA
    MOV DS, AX

    ; --- Parte 1: Leer de ARRAY_1 y hacer PUSH para apilar los valores
    
    ; Cargar el primer elemento (1111h) de ARRAY_1 y lo guardaremos en el resgistro  AX
    MOV AX, ARRAY_1
    
    ; Cargar el segundo elemento (2222h) en BX
    
    MOV BX, ARRAY_1+2     ;Copia el valor de BX (que es 1111h) en la segunda posición de ARRAY_2     
    
    ;Al final de esto, ARRAY_2 contiene [2222h, 1111h].    
    
    
    
    ; Meter los valores a la Pila (Stack)
    PUSH AX     ; Pila Contiene: [1111h]
    PUSH BX     ; Pila Contiene: [2222h] <-- TOPE
    ;                  [1111h]
    
    ; --- Parte 2: Hacer POP y guardar en ARRAY_2 ---
    ; La Pila es LIFO (Last-In, First-Out)
    ; El último que entró (BX=2222h) será el primero en salir.

    ; Sacar el valor del tope (2222h) y guardarlo en AX
    POP AX      ; AX ahora vale 2222h. La Pila queda con [1111h]
    
    ; Sacar el siguiente valor (1111h) y guardarlo en BX
    POP BX      ; BX ahora vale 1111h. La Pila queda vacía.
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
                                                                                  
    ; --- Parte 3: Guardar en el nuevo arreglo ---
    
    ; Guardar el primer valor que sacamos (AX=2222h) en ARRAY_2
    MOV ARRAY_2, AX
    
    ; Guardar el segundo valor (BX=1111h) en la siguiente posición
    MOV ARRAY_2+2, BX

    ; --- Resultado ---
    ; ARRAY_1 sigue siendo [1111h, 2222h]
    ; ARRAY_2 ahora es   [2222h, 1111h] (invertido)

    ; --- Fin del programa (Código estándar de DOS) ---
    MOV AH, 4Ch
    INT 21h

END INICIO