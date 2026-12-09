section .bss
  a resw 1
  b resw 1

section .text
global main
extern c_function

main:
  ; RSP is here
  mov rsi, 10
  mov rdi, 20
  push rsi
  push rdi
  ; RSP is here
  ; call modifies RSP not RBP
  call function ; Automatically pushes return address onto the stack [10, 20, ret_addr <- (top of stack)]

  pop rdi
  pop rsi

  mov eax, 0
  ret

function:
  ; At this point RSP contains ret_addr of caller
  push rbp
  mov rbp, rsp  ; Preserve RBP of caller fn ,just in case we might jump to another mem loc
  ; RSP == RBP

  mov rsi, [rbp + 16]
  mov rdi, [rbp + 24]

  ; call modifies RSP not RBP
  call c_function

  mov rsp, rbp
  pop rbp
  ret


section .note.GNU-stack noalloc noexec nowrite progbits