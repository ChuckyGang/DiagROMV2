#!/usr/bin/env python3
"""ELF (m68k, big-endian) -> raw binary, like 'objcopy -O binary'.

Used by Makefile.bartman because Bartman's toolchain ships no objcopy.
Every PT_LOAD segment's file bytes are placed at (load address - base);
the output runs from base to the end of the last segment. The result then
goes through tools/fixbin.py and build checksum exactly like the normal build.

Usage: elf2bin.py in.elf out.bin [base=0xF80000]
"""
import struct
import sys


def main():
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    src, dst = sys.argv[1], sys.argv[2]
    base = int(sys.argv[3], 0) if len(sys.argv) > 3 else 0xF80000
    data = open(src, 'rb').read()
    if data[:4] != b'\x7fELF' or data[4] != 1 or data[5] != 2:
        sys.exit('elf2bin: not a 32-bit big-endian ELF')
    phoff, = struct.unpack_from('>I', data, 28)
    phentsize, phnum = struct.unpack_from('>HH', data, 42)
    segs = []
    for i in range(phnum):
        p_type, p_offset, _vaddr, p_paddr, p_filesz, _memsz, _f, _a = \
            struct.unpack_from('>8I', data, phoff + i * phentsize)
        if p_type == 1 and p_filesz:
            if p_paddr < base:
                sys.exit(f'elf2bin: segment at {p_paddr:#x} below base {base:#x}')
            segs.append((p_paddr - base, data[p_offset:p_offset + p_filesz]))
    if not segs:
        sys.exit('elf2bin: no loadable segments')
    out = bytearray(max(off + len(b) for off, b in segs))
    for off, b in segs:
        out[off:off + len(b)] = b
    open(dst, 'wb').write(out)
    print(f'elf2bin: {len(out)} bytes -> {dst}')


if __name__ == '__main__':
    main()
