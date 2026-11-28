
;MATERIA: LENGUAJES DE INTERFAZ
;HORARIO: 8 a 9 AM
;DOCENTE: JOSE LUIS MEDINA JIMENEZ
;ALUMNO: SAlAZAR ORTIZ CARLOS ALBERTO
;UNIDAD: 4

INCLUDE Irvine32.inc

.data
	aviso        BYTE "Presione una tecla para avanzar. ", 0   ; mensaje de aviso
	textoInicial BYTE "ABCD", 0                                ; texto original
	remplazo     BYTE "XY", 0                                  ; texto que va encima de "CD"

.code
main PROC
	; Pone fondo azul con letras amarillas y limpia la pantalla
	mov  eax, yellow + (blue*16)
	call SetTextColor
	call Clrscr

	; Muestra el primer mensaje y espera que presiones una tecla
	mov  edx, OFFSET aviso
	call WriteString
	call ReadChar

	; Mueve el cursor a la columna 4, fila 2
	mov  dl, 4
	mov  dh, 2
	call Gotoxy

	; Imprime "ABCD" en esa posicion y espera otra tecla
	mov  edx, OFFSET textoInicial
	call WriteString
	call ReadChar

	; Mueve el cursor a la columna 6, fila 2 (justo sobre la 'C')
	mov  dl, 6
	mov  dh, 2
	call Gotoxy

	; Cambia el color a letras negras con fondo blanco
	mov  eax, black + (white*16)
	call SetTextColor

	; Escribe "XY" encima de "CD" y espera una tecla
	mov  edx, OFFSET remplazo
	call WriteString
	call ReadChar

	; Regresa los colores originales de la consola
	mov  eax, lightGray + (black*16)
	call SetTextColor
	exit                                ; fin del programa
main ENDP
END main