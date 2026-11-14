OUTPUT_FORMAT(binary)

SECTIONS
{
  . = 0x1000;

  .text ALIGN(16) : {
    *(.text.entry)
    *(.text*)
  }

  .rodata ALIGN(16) : {
    *(.rodata*)
  }

  .data ALIGN(16) : {
    *(.data*)
  }

  .bss ALIGN(16) : {
    _bss_start = .;
    *(.bss*)

    _bss_end = .;
  }

  . += 0x1000;
  _stack_top = .;
}
