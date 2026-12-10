section .bss
    result resq 1

section .data
    message db "Hello", 10
    message_len equ $ - message

section .text
global main
extern hello
extern _3_param_fn
extern print

; main:
;     lea rdi, [rel message]  ; first argument: pointer
;    mov rsi, message_len    ; second argument: length
;     mov rdx, 99
;     call hello

;     mov eax, 0
;     ret

; rax, rbx, rcx, rdx, rsi, rdi, rbp, r8, r9
; eax

main:
  mov rdi, 12
  mov rsi, 23
  mov rdx, 54
  call _3_param_fn
  mov [result], rax

  mov rdi, [rel result]
  call print

  mov eax, 0
  ret
  
  