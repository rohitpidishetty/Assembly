section .bss
    buffer resb 100

section .data
    prompt db "Enter your name: "
    prompt_len equ $ - prompt

section .text
global _start

_start:
    ; Print prompt
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, prompt
    mov rdx, prompt_len
    syscall

    ; Read input
    mov rax, 0          ; sys_read
    mov rdi, 0          ; stdin
    mov rsi, buffer
    mov rdx, 100
    syscall

    ; Print input
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, buffer
    
    ; Calculate length
    mov rdx, 0

    count:
      cmp byte [rsi + rdx], 0
      je done
      inc rdx
      jmp count

    done:

    syscall

    ; Exit
    mov rax, 60       ; sys_exit
    xor rdi, rdi      ; exit status = 0
    syscall


; nasm -f elf64 input.asm -o input.o
; ld input.o -o input
; ./input