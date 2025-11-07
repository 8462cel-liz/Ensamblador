.MODEL SMALL
.STACK 100H

.DATA
    ; Mensaje a imprimir. '13, 10' son salto de línea. '$' es el terminador.
    MENSAJE DB 13, 10, 'Hola desde el subprograma!$'

.CODE
INICIO:
    ; 1. Inicializar el segmento de datos
    MOV AX, @DATA
    MOV DS, AX

    ; 2. Configurar el contador del bucle
    MOV CX, 03  ; Repetir 3 veces

LOOP_INICIO:
    ; 3. Cargar la dirección del mensaje
    MOV DX, OFFSET MENSAJE  ; Mueve la dirección del mensaje a DX

    ; 4. Llamar al subprograma para imprimir
    CALL Imprimir           ; Llama a la subrutina "Imprimir"

    ; 5. Control del bucle
    LOOP LOOP_INICIO        ; Decrementa CX y salta a LOOP_INICIO si CX != 0

    ; Al terminar el bucle, saltar a finalizar
    JMP finalizar

; -----------------------------------------------------------------
; Subprograma para Imprimir (Usando Etiqueta + RET)
; -----------------------------------------------------------------
Imprimir:
    MOV AH, 09H             ; Función de DOS para imprimir cadena (requiere DX)
    INT 21H                 ; Ejecuta la impresión

    RET                     ; Regresa al punto después del último CALL
; -----------------------------------------------------------------

finalizar:
    MOV AH, 4CH             ; Función de DOS para terminar el programa
    INT 21H                 ; Finaliza la ejecución

END INICIO