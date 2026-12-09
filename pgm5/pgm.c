#include<stdio.h>

void c_function(short a, short b) {
  printf("%d - %d", a, b);
}


/**
 

gcc -c -fno-pie -fno-stack-protector pgm.c -o pgm.o
nasm -f elf64 pgm5.asm -o pgm5.o
gcc -no-pie pgm.o pgm5.o -o program
./program

 */