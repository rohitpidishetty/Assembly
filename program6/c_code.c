#include<stdio.h>

typedef unsigned long us_long;


us_long sys_write(char *buffer, us_long length) {
  for (us_long i = 0; i < length; i++) 
    printf("%c", buffer[i]);
  printf("\n");
  return length;
}

us_long sys_read(char *buffer, us_long length) {
    us_long i = 0;

    while (i < length) {
        int c = getchar();

        if (c == EOF || c == '\n')
            break;

        buffer[i++] = (char)c;
    }

    buffer[i] = '\0';
    return i;
}
us_long syscall(us_long rdi, us_long rsi, char *rdx, us_long rcx) {
  switch (rdi) {
    case 0: // stdin
      switch (rsi)
      {
      case 0: // read
        return sys_read(rdx, rcx);
        break;
      
    
      }
    break;
    case 1:  // stdout
      switch (rsi) {
        case 0:  // write
          return sys_write(rdx, rcx);
          break;

        
        }
      break;


    }
    return -1;
}

/**
 

gcc -c -fno-pie -fno-stack-protector c_code.c -o c_code.o
nasm -f elf64 main.asm -o main.o
gcc -no-pie main.o c_code.o  -o program
./program




 */