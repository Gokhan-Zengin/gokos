all: img.bin

boot.bin: boot.s
	nasm boot.s -o boot.bin

kernel_entry.o: kernel_entry.s
	nasm -f elf32 kernel_entry.s -o kernel_entry.o

kernel.o: kernel.c
	i686-elf-gcc -m32 -ffreestanding -fno-pie -c kernel.c -o kernel.o

kernel.bin: kernel.o kernel_entry.o
	i686-elf-ld -m elf_i386 -T linker.ld -o kernel.bin kernel_entry.o kernel.o

img.bin: boot.bin kernel.bin
	cat boot.bin kernel.bin > img.bin
clear:
	rm -rf boot.bin kernel.bin kernel.o kernel_entry.o 
run: img.bin
	qemu-system-i386 img.bin
