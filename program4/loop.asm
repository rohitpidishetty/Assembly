section .text
global main
extern print_val

main:
  push rbx
  mov rbx, 1

  call loop_fn

  pop rbx

  mov eax, 0
  ret


loop_fn:
  push rbx

  for_loop:
    mov rdi, rbx
    call print_val

    add rbx, 2

    cmp rbx, 10
    jl for_loop

  pop rbx
  ret

section .note.GNU-stack noalloc noexec nowrite progbits