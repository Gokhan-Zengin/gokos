[org 0x7c00]    ;bootloader is loaded to 0x7c00 by bios
cli             ;stop interrupts
mov [drive_num], dl
xor ax, ax      ;set segment registers to 0
mov ds, ax
mov ss, ax
mov bp, 0x7c00  ;set tos to 0x7c00
mov sp, bp
jmp 0x0000:boot ;set cs register

boot:
  ; TODO: check available disk to read
  mov ah, 0x02  ;Read Disk
  mov al, 20    ;#Sectors to read
  mov ch, 0     ;track number
  mov cl, 2     ;sector number
  mov dh, 0     ;head number
  mov dl, [drive_num]
  mov bx, KERNEL_ADDR;kernel adress
  int 0x13
  
  lgdt [GDT_Descriptor]  ;activate protected mode
  mov eax, cr0    
  or al, 1
  mov cr0, eax

  jmp CODE_SEG:start_protected_mode

[bits 32]
start_protected_mode:
  mov ax, DATA_SEG  ;set segment regsiters to GDT descriptors
  mov ds, ax
  mov ss, ax
  mov es, ax
  mov fs, ax
  mov gs, ax

  jmp KERNEL_ADDR

  jmp $             ;halt

drive_num:
  db 0

welcome:
  db "Welcome to GokOS!", 0

GDT_Start:
  null_descriptor:
    dd 0
    dd 0
  code_descriptor:
    dw 0xffff
    dw 0
    db 0
    db 10011010b
    db 11001111b
    db 0
  data_descriptor:
    dw 0xffff
    dw 0
    db 0
    db 10010010b
    db 11001111b
    db 0
GDT_End:

GDT_Descriptor:
  dw GDT_End - GDT_Start - 1
  dd GDT_Start

CODE_SEG equ code_descriptor - GDT_Start
DATA_SEG equ data_descriptor - GDT_Start

KERNEL_ADDR equ 0x1000

times 510 -($ - $$) db 0 ; bootsector is 512 bytes
db 0x55, 0xaa
