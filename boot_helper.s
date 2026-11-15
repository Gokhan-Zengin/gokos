print:          ;si = null terminated string
  push ax
  push bx
  push si
  xor bx, bx
.print_loop:
  cmp byte [si], 0
  je .print_done
  mov ah, 0x0e
  mov al, [si]
  int 0x10
  inc si
  jmp .print_loop
.print_done:
  pop si
  pop bx
  pop ax
  ret
