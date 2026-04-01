kernel: kasm.o
	ld -m elf_i386 -T link.ld -o kernel kasm.o kc.o

kasm.o: kc.o
	nasm -f elf32 kernel.asm -o kasm.o

kc.o:
	gcc -fno-stack-protector -m32 -c kernel.c -o kc.o
