section .bss
  input resb 50

section .data
  message db "Hello World"
  len equ $ - message

section .text
global main

extern syscall

main:
  ; Print on screen
  mov rdi, 1
  mov rsi, 0
  mov rdx, message
  mov rcx, len
  call syscall

  ; Read from user
  mov rdi, 0
  mov rsi, 0
  mov rdx, input
  mov rcx, 49
  call syscall

  ; Print on screen
  xor rcx, rcx
  mov rdi, 1
  mov rsi, 0
  mov rdx, input
  mov rcx, 0
  ; Calculate len of input
length:
  cmp byte [rcx + rdx], 0
  je break
  inc rcx
  jmp length
break:

  call syscall

  mov eax, 0
  ret

section .note.GNU-stack noalloc noexec nowrite progbits