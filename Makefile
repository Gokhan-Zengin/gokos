all: boot.bin

boot.bin: boot.s
	nasm boot.s -o boot.bin

run: boot.bin
	qemu-system-i386 boot.bin

