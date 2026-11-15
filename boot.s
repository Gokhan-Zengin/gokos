[org 0x7c00]    ;bootloader is loaded to 0x7c00 by bios
[bits 16]

cli             ;stop interrupts
mov [drive_num], dl
xor ax, ax      ;set segment registers to 0
mov ds, ax
mov ss, ax
mov es, ax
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

setup_vbe:
  mov di, vbe_info_block
  mov dword [es:di], 'VBE2'
  mov ah, 0x4f  ;Return VBE Controller Information
  mov al, 0
  int 0x10

  test ah, ah
  jne vba_err

  

  jmp activate_protected_mode

vba_err:
  mov si, vba_err_msg
  call print
  jmp halt

activate_protected_mode:
  lgdt [GDT_Descriptor]  
  mov eax, cr0    
  or al, 1
  mov cr0, eax

  jmp CODE_SEG:start_protected_mode

halt:
  jmp $

%include "boot_helper.s"

%include "boot_protected.s"

; ---- DATA ----

drive_num:
  db 0

welcome:
  db "Welcome to GokOS!", 0

vba_err_msg:
  db "An error occured with vba!", 0

%include "boot_gdt.s"

KERNEL_ADDR equ 0x1000

times 510 -($ - $$) db 0 ; bootsector is 512 bytes
db 0x55, 0xaa


struc VbeInfoBlock
  .VbeSignature       resb 4    ; VBE Signature
  .VbeVersion         resw 1    ; VBE Version
  .OemStringPtr       resd 1    ; VbeFarPtr to OEM String
  .Capabilities       resd 1    ; Capabilities of graphics controller
  .VideoModePtr       resd 1    ; VbeFarPtr to VideoModeList
  .TotalMemory        resw 1    ; Number of 64kb memory blocks
  .OemSoftwareRev     resw 1    ; VBE implementation Software revision
  .OemVendorNamePtr   resd 1    ; VbeFarPtr to Vendor Name String
  .OemProductNamePtr  resd 1    ; VbeFarPtr to Product Name String
  .OemProductRevPtr   resd 1    ; VbeFarPtr to Product Revision String
  .Reserved           resb 222  ; Reserved for VBE implementation scratch
  .OemData            resb 256  ; Data Area for OEM Strings
endstruc

section .bss
vbe_info_block: resb VbeInfoBlock_size
