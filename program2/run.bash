gcc -c -fno-pie -fno-stack-protector call.c -o call.o

nasm -f elf64 pgm2.asm -o pgm2.o

gcc -no-pie pgm2.o call.o -o program

./program