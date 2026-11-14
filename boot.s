[org 0x7c00]    ;bootloader is loaded to 0x7c00 by bios

mov bx, str
print:
  mov ah, 0xe
  mov al, [bx]
  test al, al
  je done
  int 0x10
  inc bx
  jmp print
done:
  jmp $


str:
  db "Welcome to GokOS!", 0

times 510 -($ - $$) db 0
db 0x55, 0xaa
