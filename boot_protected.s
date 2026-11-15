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

