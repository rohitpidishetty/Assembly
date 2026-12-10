section .data
    message db "Hello World", 10
    len equ $ - message

section .text
global _start

_start:
    mov rax, 1          ; syscall: write
    mov rdi, 1          ; stdout
    lea rsi, [message]  ; address of message
    mov rdx, len        ; number of bytes
    syscall

    mov rax, 60         ; syscall: exit
    mov rdi, 0          ; exit code 0
    syscall