section .text
global main
extern stack
main:

  ; Each reg holds 8 bytes, thus we do +8, +16, +24...
  mov rdi, 12
  mov rsi, 23

  push rdi
  push rsi
  ; rsp will be here

  call read_stack

  ; Exit
  mov rax, 60
  mov rdi, 0
  syscall

read_stack:
  push rbp ; helps accessing fn params
  mov rbp, rsp

  mov rdi, [rbp + 16]
  mov rsi, [rbp + 24]

  call stack

  pop rbp



  ret





; rsp (reserved stack pointer), rbp (reserved base pointer)