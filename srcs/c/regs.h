#pragma once
/*
 * Compiler portability for register arguments.
 *
 * Normal build (Bebbo m68k-amigaos-gcc, `make`): every macro expands to exactly
 * the old code, e.g. REG("d0") -> __asm("d0"). No glue code is built or linked.
 *
 * Debug build (Bartman m68k-amiga-elf-gcc, `make -f Makefile.bartman`, used by
 * F5 in VS Code): GCC 15 has no per-parameter registers, so
 *   REG(r)    vanishes            -> normal stack arguments
 *   STK(n)    C function called from asm: C symbol becomes _<n>_stk,
 *             glue _<n> takes the registers and calls it
 *   ASMFN(n)  asm routine called from C: C calls _<n>_stk,
 *             glue loads the registers and calls the asm _<n>
 *   VARS      a6 'globals' parameter -> unused dummy; the body then uses the
 *             global register variable 'globals' (a6), which is the same value
 * tools/gen_glue.py writes the glue from the STK/ASMFN prototypes.
 * Rule: put STK/ASMFN on the FIRST prototype each .c file sees (headers).
 */
#ifdef BARTMAN
#define REG(r)
#define STK(n)       __asm__("_" #n "_stk")
#define ASMFN(n)     __asm__("_" #n "_stk")
#define VARS         volatile struct GlobalVars *vars_unused_ __attribute__((unused))
#define __interrupt  __attribute__((interrupt))
#else
#define REG(r)       __asm(r)
#define STK(n)
#define ASMFN(n)
#define VARS         volatile struct GlobalVars* globals __asm("a6")   // use this when transitioning from ASM to C, or from IRQs
#endif
