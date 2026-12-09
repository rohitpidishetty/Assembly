#include <stdio.h>

void print_val(unsigned long rdi) {
  printf("%lu\n",rdi);
}

/**

gcc -c -fno-pie -fno-stack-protector pgm4.c -o pgm4.o
nasm -f elf64 loop.asm -o loop.o
gcc -no-pie pgm4.o loop.o -o program
./program
  
 */