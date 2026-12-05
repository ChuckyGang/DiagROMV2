.PHONY: clean

OUTDIR=build

DATEOPS= /t 
CP := copy
MD = md $(subst /,\,$(1)) > nul
ifneq ($(OS),Windows_NT)
DATEOPS= +"%Y-%m-%d"
CP := cp
MD = mkdir -p $(1) > /dev/null
endif
NDK_INC := ./ndk/Include_H
AS := /opt/amiga/bin/vasmm68k_mot
ASOPTS := -DDEBUG=0 -quiet -m68000 -no-opt -Fhunk -I. -I$(OUTDIR)/srcs -Isrcs/asm/amiga
CC := /opt/amiga/bin/m68k-amigaos-gcc
#CFLAGS := -DDEBUG=2 -mcpu=68000 -O2 -g -mregparm=4 -ffixed-a6 -fomit-frame-pointer -I$(NDK_INC) -I. -Isrcs

# DEBUGCODE=1: build a debug ROM that skips the "hold a key" gate and menu
# system, forces serial on, and runs srcs/c/debugcode.c's DebugCode() —
# a clean, dedicated home for ad-hoc hardware experiments (boots straight to
# serial, no menu chrome in the way). Falls through to the normal menu
# system afterward as a fallback. Usage: `make DEBUGCODE=1`.
DEBUGCODE ?= 0
CFLAGS := -DDEBUG=2 -DROM_BASE=0xF80000 -DDEBUGCODE_BUILD=$(DEBUGCODE) -mcpu=68000 -O0 -ffixed-a6 -fomit-frame-pointer -I$(NDK_INC) -I. -Isrcs

$(info NDK is $(NDK_INC))
LN := /opt/amiga/bin/m68k-amigaos-gcc
#LNFLAGS := -t -M
OC := /opt/amiga/bin/m68k-amigaos-objcopy

SRCS =$(wildcard srcs/**/*.c) $(wildcard srcs/c/amiga/*.c) $(wildcard srcs/**/*.s)
OBJS =$(addprefix $(OUTDIR)/,$(filter %.o,$(SRCS:.c=.o)))
OBJS+=$(addprefix $(OUTDIR)/,$(filter %.o,$(SRCS:.s=.o)))
OBJS+=$(OUTDIR)/data/TopazFont.o

# Create output dirs
DIRS:=$(OUTDIR) $(patsubst %/,%,$(dir $(OBJS)))
$(foreach dir,$(DIRS),$(shell $(call MD,$(dir))))

# always regenerate builddate.i (only picked up if inputs change)
$(shell date $(DATEOPS) > $(OUTDIR)/srcs/builddate.i)

all: diagrom.rom $(OUTDIR)/diagrom.exe
	@mkdir -p roms/a1200
	cp $< roms/a1200/DiagROM

ROM_SIZE := 524288

diagrom.rom: $(OUTDIR)/diagrom_nosum.bin $(OUTDIR)/checksum
	$(OUTDIR)/checksum $< $@
	python3 tools/mkrom.py $@
	@SIZE=$$(wc -c < $@); \
	if [ $$SIZE -ne $(ROM_SIZE) ]; then \
		echo "ERROR: ROM size is $$SIZE bytes, expected $(ROM_SIZE) (512KB)!"; \
		exit 1; \
	else \
		echo "ROM size OK: $$SIZE bytes"; \
	fi

$(OUTDIR)/diagrom_nosum.exe: $(OBJS)
	$(LN) -nostartfiles -nostdlib -Wl,-Map,$@.txt -T srcs/link.txt $(OBJS) -o $@ $(LNFLAGS)

$(OUTDIR)/diagrom_nosum.bin: $(OUTDIR)/diagrom_nosum.exe
	$(OC) -O binary $< $@
	python3 tools/fixbin.py $@

$(OUTDIR)/%.bin: $(OUTDIR)/%.exe
	$(OC) -O binary $< $@

$(OUTDIR)/diagrom.exe: $(OBJS)
	$(LN) -nostartfiles -nostdlib -Wl,-Map,$@.txt -T srcs/link_exe.txt $(OBJS) -o $@ $(LNFLAGS)

$(OUTDIR)/%.o: %.s
	$(AS) $(ASOPTS) $< -o $@

$(OUTDIR)/%.o: %.c
	$(CC) $(CFLAGS) -o $@ -c $<

$(OUTDIR)/data/TopazFont.o: data/TopazFont.bin
	@mkdir -p $(dir $@)
	$(OC) -I binary -O amiga -B m68k $< $@
	$(OC) --redefine-sym _binary_data_TopazFont_bin_start=_RomFont $@

$(OUTDIR)/%.i: %.h
	python3 tools/h2i.py $< -o $@ -- -I libc

$(OUTDIR)/checksum: tools/checksum.c
	gcc $< -o $@


clean:
	rm -fr diagrom.rom $(OUTDIR) *.lst a.out *~ \#* split

# all objects depend on this Makefile
$(OBJS): Makefile

# explicit dependencies for asm sources
ASM_SRCS = $(wildcard srcs/**/*.s)
ASM_OBJS = $(addprefix $(OUTDIR)/,$(filter %.o,$(SRCS:.s=.o)))
$(ASM_OBJS): $(OUTDIR)/srcs/globalvars.i

# C objects must be rebuilt when the shared headers change - otherwise C and
# asm disagree on the GlobalVars layout (asm picks up globalvars.i at once)
C_OBJS = $(addprefix $(OUTDIR)/,$(filter %.o,$(SRCS:.c=.o)))
$(C_OBJS): srcs/globalvars.h $(wildcard srcs/c/*.h)

# quick test run
run_a500: diagrom.rom
	# Use 'socat pty,raw,echo=0,link=/tmp/virtual-serial-port -,raw,echo=0,crlf' to read serial
	fs-uae --console_debugger=1 --kickstart_file=diagrom.rom --console_debugger=1 --serial_port=/tmp/virtual-serial-port --joystick_port_0=none --joystick_port_1=none --window_width=1280 --window_height=1024 --scale_x=2.0 --scale_y=2.

# quick test run (A1200)
run_a1200: diagrom.rom
	fs-uae --console_debugger=1 --amiga-model=A1200 --cpu=68040 --chip_memory=2048 --fast_memory=8192 --kickstart_file=diagrom.rom --floppy_drive_0_type=0 --floppy_drive_0=data/Install31.adf --hard_drive_0=/home/john/Documents/Code/DiskPart/test/test.hdf --hard_drive_0_controller=ide0_mainboard --serial_port=/tmp/virtual-serial-port --joystick_port_0=none --joystick_port_1=none --window_width=1280 --window_height=1024 --scale_x=2.0 --scale_y=2.0

# quick test run (A4000)
run: diagrom.rom
	fs-uae --console_debugger=1 --amiga-model=A4000/040 --chip_memory=2048 --fast_memory=8192 --kickstart_file=diagrom.rom --floppy_drive_0_type=0 --floppy_drive_0=data/Install31.adf --hard_drive_0=/home/john/Documents/Code/DiskPart/test/test.hdf --hard_drive_0_controller=ide0_mainboard --serial_port=/tmp/virtual-serial-port --joystick_port_0=none --joystick_port_1=none --window_width=1280 --window_height=1024 --scale_x=2.0 --scale_y=2.0

# quick test run (A3000 — HDF attached as SCSI via scsi0_a3000)
run_a3000: diagrom.rom
	fs-uae --console_debugger=1 --amiga-model=A3000 --cpu=68030 --chip_memory=2048 --fast_memory=8192 --kickstart_file=diagrom.rom --floppy_drive_0_type=0 --floppy_drive_0=data/Install31.adf --hard_drive_0=/home/john/Documents/Code/DiskPart/test/test.hdf --hard_drive_0_controller=scsi0_a3000 --serial_port=/tmp/virtual-serial-port --joystick_port_0=none --joystick_port_1=none --window_width=1280 --window_height=1024 --scale_x=2.0 --scale_y=2.0
