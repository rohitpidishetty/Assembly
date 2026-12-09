#include <stdio.h>

void hello(const char *data, unsigned long length, unsigned long param3) {
    for (unsigned long i = 0; i < length; i++) {
        putchar(data[i]);
    }

    printf("%lu\n", param3);
}

typedef unsigned long usl;

usl _3_param_fn(usl a, usl b, usl c) {

   printf("%lu\n", a);
    printf("%lu\n", b);
     printf("%lu\n", c);
     return (a+b+c);
}


void print(usl val) {
    printf("%lu\n", val);
}

/**
 * 
gcc -c -fno-pie -fno-stack-protector call.c -o call.o

nasm -f elf64 pgm2.asm -o pgm2.o

gcc -no-pie pgm2.o call.o -o program

./program
 */