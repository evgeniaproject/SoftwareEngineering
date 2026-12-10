section .data
    msg db '4-1*3 = '
    digit db '0', 10         ; место для цифры и перевод строки
    len equ $ - msg          ; длина всей строки

section .text
    global _start

_start:
    mov eax, 1               ; EAX = 1
    mov ebx, 3               ; EBX = 3
    mul ebx                  ; EAX = 1 * 3 = 3
    mov ebx, 4               ; EBX = 4
    sub ebx, eax             ; EBX = 4 - 3 = 1

    add bl, '0'              ; превращаем число 1 в символ '1'
    mov [rel digit], bl      ; записываем символ в строку

    mov eax, 1
    mov edi, 1               ; вывод
    lea rsi, [rel msg]
    mov edx, len             ; сколько байтов вывести
    syscall

    mov eax, 60              ; номер команды завершения (exit)
    xor edi, edi             ; код завершения 0 — успех
    syscall
	