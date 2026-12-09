#include <stdio.h>

void stack(unsigned long rdi, unsigned long rsi) {
  printf("%lu - %lu\n",rdi, rsi);
}

/**

gcc -c -fno-pie -fno-stack-protector pgm3.c -o pgm3.o
nasm -f elf64 stack.asm -o stack.o
gcc -no-pie pgm3.o stack.o -o program
./program
  
 */