; Materia: Lenguajes de Interfaz
; Unidad: #4
; Alumno: Villalba Rodriguez Kevin Eliazar
; No.Control: 23170369
; Horario: 10:00 - 11:00
; Docente: Ing. José Luis Medina Jiménez
; Práctica 01: Posicionamiento del cursor y cambio de colores en consola

INCLUDE Irvine32.inc

.data
aviso        BYTE "Presiona una tecla para avanzar.", 0
MensajeInicio BYTE "ABCD", 0
reemplazo    BYTE "XY", 0

.code
main PROC
    ; Manipulacion de color de consola y texto

    mov eax, 02h + (0eh*16)
    call SetTextColor
    call Clrscr                 ; limpia la pantalla con el nuevo color

    mov edx, OFFSET aviso
    call WriteString
    call ReadChar               ; espera una tecla

    ; Mover el cursor a columna 60, fila 20
    mov dl, 60                  ; DL = columna (X)
    mov dh, 20                   ; DH = fila (Y)
    call Gotoxy

    mov edx, OFFSET MensajeInicio
    call WriteString            ; imprime "ABCD"
    call ReadChar

    ; Mover el cursor a columna 61, fila 20 (sobre la "B")
    mov dl, 61
    mov dh, 20
    call Gotoxy
    call ReadChar

    mov eax, 5 + (white*16)
    call SetTextColor

    mov edx, OFFSET reemplazo
    call WriteString            ; sobrescribe "BC" con "XY" -> "AXYD"
    call ReadChar

    exit
main ENDP

END main
