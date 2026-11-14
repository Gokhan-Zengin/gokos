extern _stack_top
extern _bss_start
extern _bss_end
extern kentry

section .text.entry
_start:
  mov sp, _stack_top

  mov eax, _bss_start
  mov ebx, _bss_end
clear_bss:
  cmp eax, ebx
  jge done
  mov [eax], 0
  inc eax
  jmp clear_bss
done:
  call kentry
  jmp $
