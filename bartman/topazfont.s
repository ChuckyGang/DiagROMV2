; Bartman (ELF) build only: the normal build makes TopazFont.o with
; 'objcopy -I binary', which Bartman's toolchain does not ship.
	section	.data,data
	xdef	_RomFont
_RomFont:
	incbin	"data/TopazFont.bin"
