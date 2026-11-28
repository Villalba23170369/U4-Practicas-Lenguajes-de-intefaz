; Materia: Lenguajes de Interfaz
; Unidad: #4
; Alumno: Villalba Rodriguez Kevin Eliazar
; No.Control: 23170369
; Horario: 10:00 - 11:00
; Docente: Ing. José Luis Medina Jiménez
; Práctica 01: Posicionamiento del cursor y cambio de colores en consola

INCLUDE Irvine32.inc        

OPTION casemap:none         
                            
.data

.code
; Sumar(primero, segundo) -> resultado en EAX
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD
    mov eax, primero        ; EAX = primero
    add eax, segundo        ; EAX = primero + segundo
    ret                     ; STDCALL: MASM lo convierte en "ret 8"
Sumar ENDP

END
