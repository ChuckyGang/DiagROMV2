DiagROMV2

WHAT IS IT?

It is a diagnostic tool for the Commodore Amiga Computers.
it replaces the Kickstart ROM. (main operatingsystem, Bios or whatever you want to call it) and helps doing diagnostic of issues of the machine.
it still requires that you know a lot of the machine but can help in repairs.

output will also be done on serialport at 9600BPS 8N1   no handshake used

## License / Terms of Use

This is my project. I wrote it, I maintain it, and I am the sole developer.
(well with some exceptions)

The source code is provided for reference only. It is not open for contributions.
Do NOT submit pull requests or make changes without talking to me first.
If you have a suggestion or idea, contact me BEFORE doing anything.

You are free to use DiagROM however you want, including commercially.
You may not distribute modified versions. Only my official releases are allowed.

The source code is made publicly available so that if something happens to me,
the project can live on. That is the only reason the source is public.

----------------------------------------------------------------------------------------
No lawyers, no legalese - just common sense and respect. if you need to twist words etc:
              no wordtwisting!  if you need to do it: NO you are wrong!
----------------------------------------------------------------------------------------


Instruction how to build this will come later.  All done in Linux/Mac OS.  even if windows is technically possible.


## Debugging in VS Code (F5) - Linux

Release ROMs are ALWAYS built with the normal `make`. The debug build below is only for
debugging. It is a separate build (`Makefile.bartman`, output in `build_bartman/`) and it
contains extra glue code that the release ROM does not have.

Needed:
- Bartman's VS Code extension "Amiga C/C++ Compile, Debug & Profile" (bartmanabyss.amiga-debug).
  Its compiler, gdb and patched fs-uae are used. The path is set for version 1.8.2.
  For another version or location, set BARTDIR (see Makefile.bartman and tools/run-emu.sh).
- Microsoft's "C/C++" extension (ms-vscode.cpptools). This one does the actual debugging.

Setup, once:
- DISABLE Bartman's extension for this workspace only: Extensions -> "Amiga C/C++ Compile,
  Debug & Profile" -> gear -> "Disable (Workspace)". It checks all .s files as GNU assembler
  and DiagROM is vasm, so you get loads of false errors and VS Code refuses to start debugging.
  The files it installed are still used, it just must not run in this workspace.
- Run and Debug (Ctrl+Shift+D): pick a "Debug DiagROM ..." entry in the dropdown.
  VS Code remembers it.
    "A1200 68030 fast" - fastest startup, NOT cycle exact
    "A500" / "A1200"   - cycle exact, slow startup

Use:
- Set breakpoints by clicking left of the line numbers (C or asm), press F5.
  It builds the debug ROM, starts fs-uae and runs to the first breakpoint.
- To debug the very first startup code: set a breakpoint at the first instruction in
  srcs/asm/earlystart.s.
- You can NOT change variables or registers from the debugger (the emulator does not support it).
- Command line: `make -f Makefile.bartman run`, then connect m68k-amiga-elf-gdb to localhost:2345.

When adding a C function with register parameters, write REG("d0") instead of __asm("d0")
and add STK(name) to its prototype in generic.h (ASMFN(name) if the function is written in asm).
See srcs/c/regs.h. If you forget, the debug build stops with an error. The release build does
not care.

BIG Thank you to Stephen Leary, Erik Hemming and Fredrik Bergström for help.

This is my FIRST C project, I am still learning.  be kind....

you can mail me at chucky@thegang.nu


Project homepage:  https://www.diagrom.com
Project Github: https://github.com/ChuckyGang/DiagROMV2


BUGREPORTS: Either as a Issue at Github (preferred) or mail to:  bugreport@diagrom.com
Do explain as much as possible..  and if it is in the start before screen: please try to include serial output.
also explain on what machine and what equiepment installed.

And DO PLEASE report Bugs!  but please try the latest version of DiagROM first. Do not send a report of a 2 year old version.

NO Bugreports generated with any kind of AI!



-- John "Chucky" Hertell
