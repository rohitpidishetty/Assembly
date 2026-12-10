#include<stdio.h>

typedef unsigned long us_long;

void print(
  us_long rdi,
  us_long rsi,
  us_long rdx, 
  us_long rcx, 
  us_long r8, 
  us_long r9 
  ) {
  printf("%lu\n", rdi);
  printf("%lu\n", rsi);
  printf("%lu\n", rdx);
  printf("%lu\n", rcx);
  printf("%lu\n", r8);
  printf("%lu\n", r9);
}

#include <stdio.h>

typedef unsigned long us_long;

void sys_write(char *buffer, us_long length) {
  for (us_long i = 0; i < length; i++) 
    printf("%c", buffer[i]);
  printf("\n");
}

void syscall(us_long rdi, us_long rsi, char *rdx, us_long rcx) {
  switch (rdi) {
    case 0: // stdin
    break;
    case 1:  // stdout
      switch (rsi) {
        case 0:  // write
          sys_write(rdx, rcx);
          break;

        default:
          printf("Unknown operation: %lu\n", rsi);
          break;
        }
      break;

      default:
        printf("Unknown file descriptor: %lu\n", rdi);
        break;
    }
}

/**
 

gcc -c -fno-pie -fno-stack-protector c_code.c -o c_code.o
nasm -f elf64 main.asm -o main.o
gcc -no-pie main.o c_code.o  -o program
./program




 */