       include "earlymacros.i"
       include "globalvars.i"        
       section "othertest",code_p
       xdef   OtherTest
       xdef   Setup
       xdef   About
       xdef   ShowMemAddress
       xdef   SystemInfoTest
	xref	_initScreen
	xref	_mainLoop
	xref	_mainMenu
        xref    _setupMenu            ; C: Setup submenu (custom screen, flashmenu.c)
        xref    _kickCheck
	xref	DetectMMU


OtherTest:
	PUSH
	jsr	_initScreen
	POP
	move.w	#7,MenuNumber(a6)
	move.b	#1,PrintMenuFlag(a6)
	jmp	_mainLoop

RTCTestC::
	jsr	_RTCTestC
	jmp	_mainMenu

kickCheck::
        jsr     _kickCheck
        jmp     _mainMenu

ShowMemAddress:
	PUSH
	jsr	_initScreen
	POP
	lea	ShowMemAdrTxt,a0
	move.l	#6,d1
	jsr	Print
	lea	ShowMemAdrTxt2,a0
	move.l	#6,d1
	jsr	Print
	lea	ShowMemAdrTxt3,a0
	move.l	#6,d1
	jsr	Print
	lea	$0,a0
	jsr	InputHexNum
	cmp.l	#-1,d0
	beq	.exit
	move.l	d0,ShowMemAdr(a6)
	jsr	binhex
	move.l	#2,d1
	jsr	Print
	lea	ShowMemTypeTxt,a0
	move.l	#6,d1
	jsr	Print
.Inploop:
	jsr	GetInput
	cmp.b	#1,BUTTON(a6)
	bne	.Inploop
	clr.l	d6				; clear d6 setting what type of read to do
	move.b	keypressed(a6),d0
	bclr	#5,d0				; make result uppercase
	cmp.b	#"B",d0
	beq	.byte
	cmp.b	#"W",d0
	beq	.word
	cmp.b	#"L",d0
	beq	.longword
	beq	.exit
.byte:
	lea	ByteTxt,a0
	jsr	Print
	move.l	#1,d6				; Set byte read
	bra	.next
.word:
	lea	WordTxt,a0
	jsr	Print
	move.l	#2,d6				; Set word read
	bra	.next
.longword:
	lea	LongWordTxt,a0
	jsr	Print
	move.l	#3,d6				; Set longword read
.next:
	lea	NewLineTxt,a0
	jsr	Print
	move.l	#0,d0
	move.l	#10,d1
	jsr	SetPos
	lea	ShowMemTxt,a0
	move.l	#5,d1
	jsr	Print
.loopa:
	move.l	#31,d0
	move.l	#10,d1
	jsr	SetPos
	move.l	ShowMemAdr(a6),a0		; Get memadress and put in a0
	clr.l	d0				; Clear d0 to be sure
	cmp.l	#1,d6				; are we in bytemode
	beq	.bytemode
	cmp.l	#2,d6
	beq	.wordmode
	move.l	(a0),d0
	bra	.modedone
.bytemode:
	move.b	(a0),d0
	bra	.modedone
.wordmode:
	move.w	(a0),d0
.modedone:
	cmp.l	d0,d7				; is it same as old value?
	beq	.same
	move.l	d0,d7
	cmp.l	#1,d6
	beq	.printbyte
	cmp.l	#2,d6
	beq	.printword
	jsr	binhex
	bra	.printdone
.printbyte:
	jsr	binhexbyte
	bra	.printdone
.printword:
	jsr	binhexword	
.printdone:
	move.w	#3,d1
	jsr	Print
.same:
	jsr	GetInput
	cmp.b	#1,BUTTON(a6)
	bne	.loopa
.exit:
	bra	OtherTest	

TF1260:
       jmp    _mainMenu

Setup:                               ; "S - Setup" main-menu item -> Setup submenu
       jsr     _setupMenu            ; '1' = Flash firmware, '9' = back (custom screen)
       jmp    _mainMenu

About:
	jsr	ClearScreen
	lea	AboutTxt,a0
	move.l	#1,d1
	jsr	Print
	lea	AboutTxt2,a0
	move.l	#7,d1
	jsr	Print
	jsr	_ClearBuffer
	jsr	WaitPressed
	jsr	WaitReleased
	jmp	_mainMenu

SystemInfoTest:
       PUSH
       jsr	_initScreen
       POP
       lea	SystemInfoTxt,a0
       move.w	#2,d1
       jsr	Print
       lea	SystemInfoHWTxt,a0
       move.w	#2,d1
       jsr	Print

       jsr	GetHWReg
       jsr	PrintHWReg

       lea	NewLineTxt,a0
       jsr	Print


       lea	WorkTxt,a0
       move.l	#6,d1
       jsr	Print

       move.l	BaseStart(a6),d0			; Get startaddress of chipmem
       jsr	binhex
       move.l	#2,d1
       jsr	Print

       lea	MinusTxt,a0
       jsr	Print


       move.l	BaseEnd(a6),d0			; Get startaddress of chipmem
       jsr	binhex
       move.l	#2,d1
       jsr	Print


       lea	WorkSizeTxt,a0
       move.l	#6,d1
       jsr	Print


       move.l	BaseEnd(a6),d0
       sub.l	BaseStart(a6),d0
       divu	#1024,d0
       swap	d0
       clr.w	d0
       swap	d0

       jsr	bindec
       move.l	#2,d1
       jsr	Print


       lea	KB,a0
       move.l	#2,d1
       jsr	Print

       lea	RomSizeTxt,a0
       move.l	#6,d1
       jsr	Print


       move.l	EndRom,d0
       sub.l	#rom_base,d0
       divu	#1024,d0
       swap	d0
       clr.w	d0
       swap	d0

       jsr	bindec
       move.l	#2,d1
       jsr	Print

       lea	KB,a0
       jsr	Print

       lea	WorkOrderTxt,a0
       move.l	#6,d1
       jsr	Print

       cmp.b	#0,WorkOrder(a6)
       beq	.normalorder


       lea	StartTxt2,a0
       jsr	Print
       bra	.orderdone
       
.normalorder:
       lea	EndTxt2,a0
       jsr	Print

.orderdone:

       lea	ChipTxt,a0
       move.l	#6,d1
       jsr	Print

       move.l	ChipStart(a6),d0
       jsr	binhex
       move.l	#2,d1
       jsr	Print
       lea	MinusTxt,a0
       jsr	Print
       move.l	ChipEnd(a6),d0
       jsr	binhex
       jsr	Print


       lea	FastTxt,a0
       move.l	#6,d1
       jsr	Print


       move.l	FastStart(a6),d0
       jsr	binhex
       move.l	#2,d1
       jsr	Print
       lea	MinusTxt,a0
       jsr	Print
       move.l	FastEnd(a6),d0
       jsr	binhex
       jsr	Print


       jsr	RomChecksum

       lea	.CpuDone,a5
       jsr	DetectCPU
.CpuDone:
       jsr	DetectMMU		; system-info only for now: refines MMU(a6) + EC/LC model string
       jsr	_PrintCPU

       clr.l	d0
       move.b	CPUGen(a6),d0
       cmp.b	#5,d0
       bne	.no060

       lea	FlagTxt,a0
       jsr	Print
       lea	PCRFlagsTxt,a0
       move.l	#2,d1
       jsr	Print
       move.l	PCRReg(a6),d0
       jsr	binstring
       move.l	#3,d1
       jsr	Print



;	move.l	#2,d1
;	lea	EXPERIMENTAL,a0
;	jsr	Print
;	move.l	#DetMMU,$80
;	trap	#0
;	move.l	d6,d0
;	move.l	#3,d1
;	jsr	bindec
;	jsr	Print

.no060


       move.l	#BusError,$8		; This time to a routine that can present more data.
       move.l	#UnimplInst,$2c
       move.l	#Trap,$80

       lea	NewLineTxt,a0
       jsr	Print
       lea	DebugROM,a0
       move.l	#3,d1
       jsr	Print

       cmp.w	#$1114,$0
       bne	.no1114at0
       lea	YES,a0
       move.l	#1,d1
       jsr	Print
       bra	.yes1114at0

.no1114at0:
       lea	NO,a0
       move.l	#2,d1
       jsr	Print
.yes1114at0

       lea	NewLineTxt,a0
       jsr	Print
       lea	DebugROM2,a0
       move.l	#3,d1
       jsr	Print
       cmp.w	#$4143,$a80004
       bne	.no1114atf8
       lea	YES,a0
       move.l	#2,d1
       jsr	Print
       bra	.yes1114atf8

.no1114atf8:
       lea	NO,a0
       move.l	#1,d1
       jsr	Print
.yes1114atf8:
       lea	DebugROM3,a0
       move.l	#3,d1
       jsr	Print

       cmp.w	#$1111,$f00000
       bne	.no1111atf0
       lea	YES,a0
       move.l	#2,d1
       jsr	Print
       bra	.donerom

.no1111atf0:
       lea	NO,a0
       move.l	#2,d1
       jsr	Print
.donerom:	

       lea	StuckButtons,a0
       move.l	#3,d1
       jsr	Print

       clr.l	d7				; Clear d7.  set it to 1 if a button was stuck.

       cmp.b	#0,STUCKP1LMB(a6)
       beq	.nop1lmb
       lea	InitP1LMBtxt,a0
       move.l	#1,d7
       move.l	#1,d1
       jsr	Print
.nop1lmb:
       cmp.b	#0,STUCKP2LMB(a6)
       beq	.nop2lmb
       lea	InitP2LMBtxt,a0
       move.l	#1,d1
       move.l	#1,d7
       jsr	Print
.nop2lmb:
       cmp.b	#0,STUCKP1RMB(a6)
       beq	.nop1rmb
       lea	InitP1RMBtxt,a0
       move.l	#1,d1
       move.l	#1,d7
       jsr	Print
.nop1rmb:
       cmp.b	#0,STUCKP2RMB(a6)
       beq	.nop2rmb
       lea	InitP2RMBtxt,a0
       move.l	#1,d1
       move.l	#1,d7
       jsr	Print
.nop2rmb:
       cmp.b	#0,DISPAULA(a6)
       beq	.nobadpaula
       lea	BadPaulaTXT,a0
       move.l	#1,d1
       move.l	#1,d7
       jsr	Print
.nobadpaula:
       cmp.b	#0,OVLErr(a6)
       beq	.noovlerr
       lea	OvlErrTxt,a0
       move.l	#1,d1
       move.l	#1,d7
       jsr	Print
.noovlerr:

       cmp.l	#0,d7
       bne	.stuck
       lea	NONE,a0
       move.l	#2,d1
       jsr	Print
.stuck:
       lea	NewLineTxt,a0
       jsr	Print
	move.L	#3,d1
	jsr	Print
       jsr	_WaitButton
       jmp	_mainMenu

PrintHWReg:
       lea	BLTDDATTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	BLTDDAT(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	DMACONRTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	DMACONR(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	VPOSRTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	VPOSR(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	NewLineTxt,a0
       jsr	Print
       lea	VHPOSRTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	VHPOSR(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	DSKDATRTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	DSKDATR(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	JOY0DATTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	JOY0DAT(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	NewLineTxt,a0
       jsr	Print
       lea	POT0DATTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	POT0DAT(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	POT1DATTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	POT1DAT(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	POTINPTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	POTINP(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	NewLineTxt,a0
       jsr	Print
       lea	SERDATRTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	SERDATR(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	DSKBYTRTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	DSKBYTR(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	INTENARTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	INTENAR(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	NewLineTxt,a0
       jsr	Print
       lea	INTREQRTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	INTREQR(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	DENISEIDTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	DENISEID(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	Space3,a0
       jsr	Print
       lea	HHPOSRTxt,a0
       move.w	#7,d1
       jsr	Print
       move.w	HHPOSR(a6),d0
       jsr	binhexword
       move.w	#3,d1
       jsr	Print
       lea	NewLineTxt,a0
       jsr	Print

       rts
