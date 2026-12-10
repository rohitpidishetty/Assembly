section .data
  message db "Hello World"
  len equ $ - message

section .text
global main
extern print
extern syscall

main:
  mov rdi, 10
  mov rsi, 20
  mov rdx, 20
  mov rcx, 20
  mov r8, 20
  mov r9, 2385
  

  call print

  mov rdi, 1
  mov rsi, 0
  lea rdx, [rel message]
  mov rcx, len
  call syscall
  

  mov eax, 0
  ret

section .note.GNU-stack noalloc noexec nowrite progbits