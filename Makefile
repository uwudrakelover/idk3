# Makefile (place at root of os/ directory)
CC=i686-elf-gcc
LD=i686-elf-ld
CFLAGS=-std=gnu99 -ffreestanding -O2 -Wall -Wextra -m32
ASM=nasm

all: os-image.iso

boot/boot.bin: boot/boot.asm
	$(ASM) -f bin $< -o $@

kernel.o: kernel/kernel.c kernel/kernel.h kernel/vga.h kernel/window.h
	$(CC) $(CFLAGS) -c kernel/kernel.c -o kernel.o

vga.o: kernel/vga.c kernel/vga.h
	$(CC) $(CFLAGS) -c kernel/vga.c -o vga.o

window.o: kernel/window.c kernel/window.h
	$(CC) $(CFLAGS) -c kernel/window.c -o window.o

kernel.elf: kernel.o vga.o window.o linker.ld
	$(LD) -m elf_i386 -T linker.ld -o kernel.elf kernel.o vga.o window.o

kernel.bin: kernel.elf
	objcopy -O binary kernel.elf kernel.bin

os-image.bin: boot/boot.bin kernel.bin
	cat boot/boot.bin kernel.bin > os-image.bin

os-image.iso: kernel.elf
	mkdir -p isodir/boot/grub
	cp kernel.elf isodir/boot/
	@printf 'set timeout=0\nset default=0\nmenuentry "MyOS" { multiboot /boot/kernel.elf }\n' \
	    > isodir/boot/grub/grub.cfg
	grub-mkrescue -o os-image.iso isodir

clean:
	rm -f *.o *.bin *.elf os-image.bin os-image.iso
	rm -rf isodir

.PHONY: all clean
