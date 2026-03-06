; boot/boot.asm
; -------------
; 512-yte primary boot sector.  Loads the kernel at 0x0010:0x0000=0x100000
; and switches to protected mode.

org 0x7c00
bits 16

start:
    cli
    xor ax,ax
    mov ss,ax
    mov sp,0x7c00
    mov ds,ax
    mov es,ax

    ; read 10 sectors starting at LBA 1 -> 0x0010:0x0000 (physical 0x100000)
    mov bx,0x0000
    mov es, bx   ; kernel destination segment
    mov bx,0x0000
    mov dl, 0x00           ; first floppy/hdd
    mov ah, 0x02           ; read sectors
    mov al, 0x0A           ; count
    mov ch, 0
    mov cl, 2              ; start at sector 2
    mov dh, 0
    int 0x13
    jc disk_error

    ; prepare GDT and switch to protected mode
    cli
    lgdt [gdt_descriptor]
    mov eax, cr0
    or  eax, 1
    mov cr0, eax

    ; far jump to clear prefetch
    jmp CODE_SEG:init_pm

[BITS 32]
init_pm:
    mov ax, DATA_SEG
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax
    mov esp, 0x90000

    call 0x100000          ; call kernel entry point

hang:
    hlt
    jmp hang

disk_error:
    hlt

; --------------------------------------------------------------------------
;  GDT  null, code, data
gdt_start:
    dq 0
    dq 0x00cf9b000000ffff   ; code segment
    dq 0x00cf93000000ffff   ; data segment
gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1
    dd gdt_start

CODE_SEG equ 0x08
DATA_SEG equ 0x10

times 510-($-$$) db 0
.dw 0xaa55
