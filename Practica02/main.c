// Materia: Lenguajes de Interfaz
// Unidad: #4
// Alumno: Villalba Rodriguez Kevin Eliazar
// No.Control: 23170369
// Horario: 10 : 00 - 11 : 00
// Docente: Ing.José Luis Medina Jiménez
// Práctica 02: Programación híbrida entre C y ensamblador
#include <stdio.h>

/* Llamado del procedimiento */
/* Sumar.asm */
int __stdcall Sumar(int primero, int segundo);

int main(void)
{
    int primero = 20;
    int segundo = 13;

    int resultado = Sumar(primero, segundo);
    printf("Resultado: %d\n", resultado);

    return 0;
}
