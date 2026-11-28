;MATERIA: LENGUAJES DE INTERFAZ
;HORARIO: 8 a 9 AM
;DOCENTE: JOSE LUIS MEDINA JIMENEZ
;ALUMNO: SAlAZAR ORTIZ CARLOS ALBERTO
;UNIDAD 4 

INCLUDE Irvine32.inc
INCLUDELIB kernel32.lib

GetLogicalDrives PROTO STDCALL

.data
titulo      BYTE "UNIDADES DISPONIBLES", 0
aviso       BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
salida      BYTE "PRESIONE ESC PARA TERMINAR", 0
msgError    BYTE "ERROR: NO SE PUDIERON LEER LAS UNIDADES", 0
unidad      BYTE "A:\", 0
mascara     DWORD ?

.code
main PROC

Actualizar:
	; Limpia la pantalla y muestra el titulo
	call Clrscr
	mov  edx, OFFSET titulo
	call WriteString
	call Crlf
	call Crlf

	; Obtiene las unidades activas del sistema en EAX
	INVOKE GetLogicalDrives
	cmp  eax, 0
	je   ErrorLectura

	; Guarda el resultado y empieza a revisar desde la letra A
	mov  mascara, eax
	mov  unidad, 'A'

Revisar:
	; Revisa si el bit de la unidad actual esta encendido
	test mascara, 1
	jz   Siguiente

	; Imprime la unidad encontrada (por ejemplo C:\)
	mov  edx, OFFSET unidad
	call WriteString
	call Crlf

Siguiente:
	; Recorre los bits a la derecha para evaluar la siguiente unidad
	shr  mascara, 1
	; Pasa a la siguiente letra del abecedario
	inc  unidad
	; Repite el proceso hasta llegar a la letra Z
	cmp  unidad, 'Z'
	jbe  Revisar

Esperar:
	; Muestra los mensajes de instrucciones al usuario
	call Crlf
	mov  edx, OFFSET aviso
	call WriteString
	call Crlf
	mov  edx, OFFSET salida
	call WriteString
	call Crlf

	; Lee la tecla presionada
	call ReadChar
	; Si presionas ESC (1Bh) sale del programa
	cmp  al, 1Bh
	je   Fin
	; Si presionas cualquier otra tecla vuelve a escanear las unidades
	jmp  Actualizar

ErrorLectura:
	; Muestra el mensaje si fallo la llamada al sistema
	mov  edx, OFFSET msgError
	call WriteString
	call Crlf
	call WaitMsg

Fin:
	; Cierra el programa
	exit

main ENDP
END main