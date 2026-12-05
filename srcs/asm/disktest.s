       include "earlymacros.i"
       include "globalvars.i"
       section "disktest",code_p
       xdef   DiskTest
       xdef   GayleTest
       xdef   GayleExp
	xdef	PrintYes
	xdef	PrintNo
	xref	_initScreen
	xref	_mainLoop
	xref	_mainMenu


DiskTest:
	PUSH
	jsr	_initScreen
	POP
	move.w	#8,MenuNumber(a6)
	move.b	#1,PrintMenuFlag(a6)
	jmp	_mainLoop



GayleTest:
       jsr	ClearScreen
	lea	GayleCheckMirrorTxt,a0
	move.l	#6,d1
	jsr	Print
	lea	GAYLE_ID_ADDR,a1			; Read Gayle address
	move.w	$dff01c,-(sp)			; Store value if intena in stack
	move.w	#$bfff,$9a(a1)			; set all enables
	move.w	#$3fff,d2			; also flag for no mirror
	cmp.w	$dff01c,d2
	bne	.nomirror
	move.w	d2,$9a(a1)			; Clear all enables
	tst	$dff01c
	bne.s	.nomirror
	moveq	#0,d2				; Mirrored
	lea	GayleMirrorTxt,a0
	move.l	#3,d1
	jsr	Print
.nomirror:
	move.w	#$3fff,$dff09c			; Clear bits
	ori.w	#$8000,(sp)			; add setbit
	move.w	(sp)+,$dff09c			; Reset values
	tst.w	d2				; Did we find mirroring
	beq	.no_hw				; yes we did. quit
	lea	GayleNoMirrorTxt,a0
	move.l	#3,d1
	jsr	Print
	lea	GayleVerTxt,a0
	move.l	#7,d1
	jsr	Print
	moveq	#0,d2
	move.b	d2,(a1)				; Value doesnt matter, just a write needed
	bsr	.get_gid_bit			; Get 4 bits
	bsr	.get_gid_bit
	bsr	.get_gid_bit
	bsr	.get_gid_bit
	bsr	.get_gid_bit			; Get 4 bits
	bsr	.get_gid_bit
	bsr	.get_gid_bit
	bsr	.get_gid_bit
	move.w	d2,d0
	jsr	binhexbyte
	move.l	#2,d1
	jsr	Print
	cmp.b	#$d1,d2				; Check for version $d1 (A1200 Gayle)
	beq.w	.A1200
	cmp.b	#$d0,d2				; Check for version $d0 (A600 Gayle)
	beq.s	.A600
	and.b	#$d0,d2				; mask out numbers.. so we can find if there are any other Dx versions..
	cmp.b	#$d0,d2				; Check for version $d0 can now be any Dx version.. so lets call it "unknown" if found
	beq.s	.Other
	lea	NoGayleTxt,a0
	move.l	#2,d1
	jsr	Print
	lea	AnyKeyMouseTxt,a0
	move.l	#4,d1
	jsr	Print
.done:
	jsr	WaitPressed
	jmp	_mainMenu
.no_hw:
	lea	GayleNoIDETxt,a0
	move.w	#1,d1
	jsr	Print
	bra	.done
.Other:
	lea	UnknownTxt,a0
	move.l	#3,d1
	jsr	Print
	lea	NewLineTxt,a0
	jsr	Print
	bra	.GayleFound
.A600:
	lea	A600Txt,a0
	move.l	#3,d1
	jsr	Print
	lea	NewLineTxt,a0
	jsr	Print
	bra	.GayleFound
.A1200:
	lea	A1200Txt,a0
	move.l	#3,d1
	jsr	Print
	lea	NewLineTxt,a0
	jsr	Print
	bra	.GayleFound
.GayleFound:
	lea	GayleIDETxt,a0
	move.w	#2,d1
	jsr	Print
	lea	$da001c,a5
	bsr	WaitRDY
	lea	NewLineTxt,a0
	jsr	Print
	cmp.b	#0,d2
	beq	.nointexit			; we had a timeout.  go to nointexit
	move.b	#$ec,d0				; Read the drive ID
	bsr	.IDECommand
.BoardServer:
	PUSH
	lea	IDEInterruptCheck,a0
	move.l	#3,d1
	jsr	Print
	POP
	moveq.l	#0,d0				; Assume it is not out interrupt
	lea	GAYLE_ADDR,a0			; Point to the board
	move.b	$1000(a0),d1			; IntChange check for int!
	bpl	.nointexit			; not ours
	PUSH
	lea	IDEInterruptDetected,a0
	move.l	#3,d1
	jsr	Print
	POP
	bsr	IDECheckStatus
						; Our interrupt, clear it
						; must clear drive first, then gayle
	move.l	$da0000,a2			; IDE_Slow
	move.b	$1c(a2),d1			; AT_Status. clears interrupt (IDE)
	PUSH
	lea	IDEInterruptCleared,a0
	move.l	#3,d1
	jsr	Print
	POP
	bsr	IDECheckStatus
	move.w	SR,d2				; Save current SR
	ori.w	#$700,sr			; Raise int priority to level 7
	move.b	$1000(a0),d1			; Gayle_intchange
	PUSH
	lea	IDEInterruptChangedReading,a0
	move.l	#3,d1
	jsr	Print
	POP
	move.w	d1,d0
	PUSH
	jsr	binhex
	move.l	#3,d1
	jsr	Print
	lea	NewLineTxt,a0
	jsr	Print
	POP
	move.b	d1,$1000(a0)			; Clear latch in gayle
	move.w	d2,sr				; Reenable normal int level
	lea	$da2002,a2			; IDE_Slow
	bsr	IDEReadData
	move.l	DiskBuffer(a6),d0
	move.l	d0,a4				; A4 now contains pointer to diskbuffer
	lea	IDESurfacesTxt,a0
	move.l	#3,d1
	jsr	Print
	clr.l	d0
	move.w	$6a(a4),d0
	jsr	bindec
	move.l	#2,d1
	jsr	Print
	lea	IDESectorsTxt,a0
	move.l	#3,d1
	jsr	Print
	move.w	$6c(a4),d0
	jsr	bindec
	move.l	#2,d1
	jsr	Print
	lea	IDECylindersTxt,a0
	move.l	#3,d1
	jsr	Print
	move.w	$68(a4),d0
	jsr	bindec
	move.l	#2,d1
	jsr	Print
	lea	IDEBlkSize,a0
	move.l	#3,d1
	jsr	Print
	move.w	$6(a4),d0
	jsr	bindec
	move.l	#2,d1
	jsr	Print
	lea	NewLineTxt,a0
	jsr	Print
	lea	IDEUnitTxt,a0
	move.l	#3,d1
	jsr	Print
	move.l	a4,a5
	add.l	#$32,a5				; step to unitname  (2d)
	move.l	#31,d7
.unitloop:
	clr.l	d0
	move.b	(a5)+,d0
	jsr	MakePrintable
	move.l	#2,d1
	jsr	PrintChar
	dbf	d7,.unitloop
	lea	REVTxt,a0
	move.l	#3,d1
	jsr	Print
	move.l	a4,a5
	add.l	#$2d,a5				; step to unitname  (2d)
	move.l	#4,d7
.unitrevloop:
	clr.l	d0
	move.b	(a5)+,d0
	jsr	MakePrintable
	move.l	#2,d1
	jsr	PrintChar
	dbf	d7,.unitrevloop
	lea	NewLineTxt,a0
	jsr	Print
	bsr	IDECheckStatus
.nointexit:
.endIDTests:
	bra	.done
.get_gid_bit:					; Read a gary/Gayle bit
	move.b	(a1),d0
	lsl.b	#1,d0
	roxl.b	#1,d2
	rts
.IDECommand:
	move.b	d0,$da001c
	rts


GAYLE_ADDR: 	equ	$da8000
GAYLE_ID_ADDR:	equ	$de1000


; Gaylecodehelp from Stephen Leary

GayleExp:
	jsr	ClearScreen
	lea	$dd201c,a5
	bsr	WaitRDY
	lea	NewLineTxt,a0
	jsr	Print
	cmp.b	#0,d2
	beq	.exit			; we had a timeout.  go to nointexit
	lea	NewLineTxt,a0
	jsr	Print
	move.b	#$ec,d0				; Read the drive ID
	move.b	d0,$dd201c
	move.l	$dd2020,a2			; IDE_Slow
	move.b	$1c(a2),d1			; AT_Status. clears interrupt (IDE)
	PUSH
	lea	IDEInterruptCleared,a0
	move.l	#3,d1
	jsr	Print
	POP
	bsr	IDECheckStatus
	move.w	SR,d2				; Save current SR
	ori.w	#$700,sr			; Raise int priority to level 7
	move.b	$1000(a0),d1			; Gayle_intchange
	PUSH
	lea	IDEInterruptChangedReading,a0
	move.l	#3,d1
	jsr	Print
	POP
	move.w	d1,d0
	PUSH
	jsr	binhex
	move.l	#3,d1
	jsr	Print
	lea	NewLineTxt,a0
	jsr	Print
	POP
	lea	$dd2020,a2			; IDE_Slow
	bsr	IDEReadData
	move.l	DiskBuffer(a6),d0
	move.l	d0,a4				; A4 now contains pointer to diskbuffer
	lea	IDESurfacesTxt,a0
	move.l	#3,d1
	jsr	Print
	clr.l	d0
	move.w	$6a(a4),d0
	jsr	bindec
	move.l	#2,d1
	jsr	Print
	lea	IDESectorsTxt,a0
	move.l	#3,d1
	jsr	Print
	move.w	$6c(a4),d0
	jsr	bindec
	move.l	#2,d1
	jsr	Print
	lea	IDECylindersTxt,a0
	move.l	#3,d1
	jsr	Print
	move.w	$68(a4),d0
	jsr	bindec
	move.l	#2,d1
	jsr	Print
	lea	IDEBlkSize,a0
	move.l	#3,d1
	jsr	Print
	move.w	$6(a4),d0
	jsr	bindec
	move.l	#2,d1
	jsr	Print
	lea	NewLineTxt,a0
	jsr	Print
	lea	IDEUnitTxt,a0
	move.l	#3,d1
	jsr	Print
	move.l	a4,a5
	add.l	#$32,a5				; step to unitname  (2d)
	move.l	#31,d7
.unitloop:
	clr.l	d0
	move.b	(a5)+,d0
	jsr	MakePrintable
	move.l	#2,d1
	jsr	PrintChar
	dbf	d7,.unitloop
	lea	REVTxt,a0
	move.l	#3,d1
	jsr	Print
	move.l	a4,a5
	add.l	#$2d,a5				; step to unitname  (2d)
	move.l	#4,d7
.unitrevloop:
	clr.l	d0
	move.b	(a5)+,d0
	jsr	MakePrintable
	move.l	#2,d1
	jsr	PrintChar
	dbf	d7,.unitrevloop
	lea	NewLineTxt,a0
	jsr	Print
	bsr	IDECheckStatus
.exit:
	lea	AnyKeyMouseTxt,a0
	move.l	#4,d1
	jsr	Print
	jsr	WaitPressed
.no_hw:
	jmp	_mainMenu

WaitRDY:
	move.w	#50,d0
	move.w	d0,GayleData(a6)
	move.l	#1,d7				; retrycounter
.loop:
	move.w	GayleData(a6),d2
	sub.w	#1,d2
	move.w	d2,GayleData(a6)
	PUSH
	lea	GayleRDYTxt,a0
	move.l	#2,d1
	jsr	Print
	POP
	move.b	(a5),d0			; Statuscommand
	and.b	#$c1,d0
       move.b	d0,d4
	PUSH
	jsr	binhexbyte
	move.w	#3,d1
	jsr	Print
	move.l	#32,d0
	jsr	PrintChar
	move.l	#40,d0
	jsr	PrintChar
	POP
	move.w	(a5),d0
	PUSH
	jsr	binhexword
	move.l	#3,d1
	jsr	Print
	move.l	#41,d0
	jsr	PrintChar
	lea	TryTxt,a0
	jsr	Print
	move.l	d7,d0
	jsr	bindec
	jsr	Print
	jsr	SameRow
	POP	
	add.l	#1,d7
	move.w	GayleData(a6),d2
	cmp.w	#0,d2
	beq	.nodisk
	cmp.b	#$40,d4
	bne	.loop
	bra	.exit
.nodisk:
	lea	NoDiskTxt,a0
	move.l	#3,d1
	jsr	Print
.exit:
	rts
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

IDECheckStatus:
	PUSH
	lea	IDEInterruptStatusReading,a0
	move.l	#3,d1
	jsr	Print
	POP
	move.b	$da8000,d0
	PUSH
	jsr	binhex
	move.l	#3,d1
	jsr	Print
	lea	NewLineTxt,a0
	jsr	Print
	POP
	rts

IDEReadData:
	move.l	#4096,d0
	jsr	GetChip				; Get block of 4K
	move.l	d0,DiskBuffer(a6)
	move.l	d0,a4				; move memoryaddress to a4 so we can use it
	; print about ide rea
	PUSH
	lea	GayleIDERead,a0
	move.l	#3,d1
	jsr	Print
	POP
	move.l	#0,d3
.loopide:
	move.w	0(a2),d0			; AT_Data;
	move.l	d0,d1
	asr.l	#8,d1
	asl.l	#8,d0
	add.b	d1,d0				; now word is byteswapped
	move.w	d0,(a4)+
	add.l	#1,d3
	cmp.l	#1024,d3
	ble	.loopide
	lea	Donetxt,a0
	move.l	#3,d1
	jsr	Print
.nomem:
	rts