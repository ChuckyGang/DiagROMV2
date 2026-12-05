       include "earlymacros.i"
       include "globalvars.i"
       section "disktest",code_p
       xdef   DiskTest
	xdef	PrintYes
	xdef	PrintNo
	xref	_initScreen
	xref	_mainLoop


DiskTest:
	PUSH
	jsr	_initScreen
	POP
	move.w	#8,MenuNumber(a6)
	move.b	#1,PrintMenuFlag(a6)
	jmp	_mainLoop



PrintYes:
	lea	YES,a0
	move.l	#2,d1
	jsr	Print
	rts
PrintNo:
	lea	NO,a0
	move.l	#1,d1
	jsr	Print
	rts

