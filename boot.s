[org 0x7c00]    ;bootloader is loaded to 0x7c00 by bios
cli             ;stop interrupts
xor ax, ax      ;set segment registers to 0
mov ds, ax
mov ss, ax
mov bp, 0x7c00  ;set tos to 0x7c00
mov sp, bp
jmp 0x0000:boot ;set cs register

boot:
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

  mov al, 'A'       ;display letter
  mov ah, 0x0f
  mov [0xb8000], ax
  jmp $             ;halt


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

times 510 -($ - $$) db 0 ; bootsector is 512 bytes
db 0x55, 0xaa
