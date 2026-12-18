/* ELF linker script for the Bartman (m68k-amiga-elf) DEBUG build only.
   Same section order as srcs/link.txt. The release build still uses link.txt. */
OUTPUT_ARCH(m68k)
ENTRY(_start_rom)

KICKSTART_ADDR = 0x0f80000;      /* Kickstart address */
KICKSTART_SIZE = 0x0080000;      /* 512kB */
MEMORY
{
  rom (rx) : ORIGIN = KICKSTART_ADDR, LENGTH = KICKSTART_SIZE
}

/* -fleading-underscore makes C call ___mulsi3 etc.; the helpers in
   bartman/math_support.S are named __mulsi3. */
PROVIDE(___mulsi3 = __mulsi3);
PROVIDE(___udivsi3 = __udivsi3);
PROVIDE(___divsi3 = __divsi3);
PROVIDE(___umodsi3 = __umodsi3);
PROVIDE(___modsi3 = __modsi3);

/* vasm's ELF output turns exported (::) EQUs into local symbols; re-create the
   ones other files use (srcs/asm/data.s). */
GFXColTestCopperSize    = GFXColTestCopperEnd  - GFXColTestCopperStart;
GFXColTestCopperWaitPos = GFXColTestCopperWait - GFXColTestCopperStart;

SECTIONS
{
  /* Debug info first, so the catch-all below can never pull it into the ROM. */
  .debug_info     0 : { *(.debug_info .gnu.linkonce.wi.*) }
  .debug_abbrev   0 : { *(.debug_abbrev) }
  .debug_line     0 : { *(.debug_line .debug_line.* .debug_line_end) }
  .debug_line_str 0 : { *(.debug_line_str) }
  .debug_str      0 : { *(.debug_str) }
  .debug_frame    0 : { *(.debug_frame) }
  .debug_aranges  0 : { *(.debug_aranges) }
  .debug_ranges   0 : { *(.debug_ranges) }
  .debug_rnglists 0 : { *(.debug_rnglists) }
  .debug_loclists 0 : { *(.debug_loclists) }
  .debug_loc      0 : { *(.debug_loc) }
  .debug_macro    0 : { *(.debug_macro) }
  .debug_str_offsets 0 : { *(.debug_str_offsets) }
  .debug_addr     0 : { *(.debug_addr) }
  /DISCARD/ : { *(.comment) *(.note*) *(.gnu.attributes) }

  .text :
  {
    _start_rom = .;
    *(startup)
    *(initstartup)
    *(CODE)
    *(generic)
    *(mainmenu)
    *(audiotest)
    *(memtest)
    *(irqcia)
    *srcs/c/irqcia.o(.text .text.*)   /* asm 'bsr _IRQTestC' etc. need 16-bit range;  */
    *(gfxtest)                        /* Bebbo's ld adds long-jump stubs, ELF ld doesn't */
    *srcs/c/gfx.o(.text .text.*)
    *(porttest)
    *(disktest)
    *(othertest)
    *(keyboardtest)
    *(autoconfig)
    *(terriblefire)
    *(.text .text.*)
    *(.rodata .rodata.*)
    *(module)
    *(gfx)
    *(data)
    *(.data .data.*)
    *(.bss .bss.* COMMON)
    *(.copperlist)
    *(.romEcsLowResCopper)
    *(.romEcsHiResCopper)
    *(.romAgaLowResCopper)
    *(.romAgaHiResCopper)
    *(.checksums)
    *(EXCLUDE_FILE(*autovec.o) *)   /* absorb any orphan sections */
    *(.autovec)                     /* autovecs always last */
  } > rom
}
