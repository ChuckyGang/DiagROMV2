	section "data",data_p
	include "earlymacros.i"
;-----------------------------------------------------------------------------------------------------------------------------------------------------------
;
; KEEP DATASTUFF HERE
;
;-----------------------------------------------------------------------------------------------------------------------------------------------------------

MEMCheckPattern::
	dc.l	$ff0000ff,$00ffff00,$ff00ff00,$00ff00ff,$ffff0000,$0000ffff,$ffffffff,$aaaaaaaa,$aaaa5555,$5555aaaa,$55555555,$f0f0f0f0,$0f0f0f0f,$0f0ff0f0,0,0

RomMenuCopper::
_RomMenuCopper::
    MenuSprite::
		dc.l	$01200000,$01220000,$01240000,$01260000,$01280000,$012a0000,$012c0000,$012e0000,$01300000,$01320000,$01340000,$01360000,$01380000,$013a0000,$013c0000,$013e0000
		dc.l	$0100b201,$0092003c,$009400d4,$008e2c81,$00902cc1,$01020000,$01080000,$010a0000,$01060020
		dc.l	$01800000,$01820f00,$018400f0,$01860ff0,$0188000f,$018a0f0f,$018c00ff,$018e0fff,$01900ff0
       MenuBplPnt::
_MenuBplPnt::
		dc.l	$00e00000,$00e20000,$00e40000,$00e60000,$00e80000,$00ea0000
		dc.l	$fffffffe	;End of copperlist
EndRomMenuCopper::
_EndRomMenuCopper::
MenuBplPntPos::	EQU	MenuBplPnt-RomMenuCopper


EndRomMenuCopperSize::	EQU	EndRomMenuCopper-RomMenuCopper
EndRomEcsCopperSize::	EQU	EndRomEcsCopper-RomEcsCopper
EndRomEcsCopper2Size::	EQU	EndRomEcsCopper2-RomEcsCopper2
RomEcsCopper::
_RomEcsCopper::
       dc.l	$01200000,$01220000,$01240000,$01260000,$01280000,$012a0000,$012c0000,$012e0000,$01300000,$01320000,$01340000,$01360000,$0138000,$013a0000,$013c0000,$013e0000
       dc.l	$01005200,$00920038,$009400d0,$008e2c81,$00902cc1,$01020000,$01080000,$010a0000
       blk.l	32,0
;MenuBplPnt2:
       dc.l	$00e00000,$00e20000,$00e40000,$00e60000,$00e80000,$00ea0000,$00ec0000,$00ee0000,$00f00000,$00f20000,$01060020
       dc.l	$fffffffe	;End of copperlist
EndRomEcsCopper::
_EndRomEcsCopper::

RomEcsCopper2::
_RomEcsCopper2::
       dc.l	$01200000,$01220000,$01240000,$01260000,$01280000,$012a0000,$012c0000,$012e0000,$01300000,$01320000,$01340000,$01360000,$0138000,$013a0000,$013c0000,$013e0000
       dc.l	$01005200,$00920038,$009400d0,$008e2c81,$00902cc1,$01020000,$01080004,$010a0004
       blk.l	32,0
;MenuBplPnt2:
       dc.l	$00e00000,$00e20000,$00e40000,$00e60000,$00e80000,$00ea0000,$00ec0000,$00ee0000,$00f00000,$00f20000,$01060020
       dc.l	$fffffffe	;End of copperlist
EndRomEcsCopper2::
_EndRomEcsCopper2::

GFXColTestCopperStart::
	dc.l	$01200000,$01220000,$01240000,$01260000,$01280000,$012a0000,$012c0000,$012e0000,$01300000,$01320000,$01340000,$01360000,$0138000,$013a0000,$013c0000,$013e0000
	dc.l	$01002200,$00920038,$009400d0,$008e2c81,$00902cc1,$01020000,$0108ffd8,$010affd8
	dc.l	$0180000f,$01800000,$01820000,$01840000,$01860000
	dc.l	$00e00000,$00e20000,$00e40000,$00e60000
GFXColTestCopperWait::
	blk.l	8*15,0
	dc.l	$01800000,$01820000,$01840000,$01860000
	dc.l	$fffffffe	;End of copperlist
GFXColTestCopperEnd::
GFXColTestCopperSize:: EQU GFXColTestCopperEnd-GFXColTestCopperStart
GFXColTestCopperWaitPos:: EQU GFXColTestCopperWait-GFXColTestCopperStart
ECSTestColor::
	dc.w	$000,$aaa,$666,$777,$777,$00b,$76e,$0b0,$397,$790,$0bb,$fff,$971,$b48,$bb0,$888
	dc.w	$999,$333,$b00,$ddd,$333,$444,$555,$666,$777,$888,$999,$aaa,$ccc,$ddd,$eee,$fff
ECSColor32::
	dc.w	$000,$fff,$eee,$ddd,$ccc,$aaa,$999,$888,$777,$555,$444,$333,$222,$111,$f00,$800
	dc.w	$400,$0f0,$080,$040,$00f,$008,$004,$ff0,$880,$440,$f0f,$808,$404,$0ff,$088,$044

Octant_Table::
	dc.b	0*4+1
	dc.b	4*4+1
	dc.b	2*4+1
	dc.b	5*4+1
	dc.b	1*4+1
	dc.b	6*4+1
	dc.b	3*4+1
	dc.b	7*4+1

ROMAudioWaves::
_ROMAudioWaves::
	ROMAudio64ByteTriangle::
    dc.b	127,119,111,103,95,87,79,71,63,55,47,39,31,23,15,6
    dc.b	-1,-9,-17,-25,-33,-41,-49,-57,-65,-73,-81,-89,-97,-105,-113,-121,-127
    dc.b	-121,-113,-105,-97,-89,-81,-73,-65,-57,-49,-41,-33,-25,-17,-9,-1
    dc.b	6,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,127,127
    EVEN
    ROMAudio32ByteTriangle::
    dc.b	127,111,95,79,63,47,31,15
    dc.b	-1,-17,-33,-49,-65,-81,-97,-113,-127
    dc.b	-113,-97,-81,-65,-49,-33,-17,-1
    dc.b	15,31,47,63,79,95,111,127,127,127
    EVEN
    ROMAudio16ByteTriangle::
    dc.b	127,95,63,31
	dc.b	-1,-33,-65,-97
    dc.b	-127,-97,-65,-33
    dc.b	-1,31,63,95
    EVEN
    ROMAudio64ByteSinus::
    dc.b 	0,-12,-25,-37,-49,-61,-72,-82,-91,-100,-107,-113,-119,-123,-126,-127
    dc.b 	-127,-127,-124,-121,-116,-110,-103,-95,-87,-77,-66,-55,-43,-31,-19,-6
    dc.b 	6,19,31,43,55,66,77,87,95,103,110,116,121,124,127,127
    dc.b 	127,126,123,119,113,107,100,91,82,72,61,49,37,25,12,0,0,0
    EVEN
    ROMAudio32ByteSinus::
    dc.b 	0,-25,-50,-73,-92,-108,-120,-126,-127,-123,-114,-101,-83,-62,-38,-12
    dc.b 	12,38,62,83,101,114,123,127,126,120,108,92,73,50,25,0,0,0
    EVEN
    ROMAudio16ByteSinus::
    dc.b 	0,-52,-95,-121,-127,-110,-75,-26,26,75,110,127,121,95,52,0,0,0
    EVEN
EndROMAudioWaves::
_EndROMAudioWaves::

Wavesize:: equ EndROMAudioWaves-ROMAudioWaves
_mempattern::	dc.l	$0000ffff,$ffff0000,$ff00ff00,$00ff00ff,$AAAAAAAA,$55555555,$5555aaaa,$aaaa5555,$ffffffff,0

SerSpeeds::		; list of Baudrates (3579545/BPS)+1
	dc.l	0,1492,373,187,94,30,0,0

AudioName::	; Pointers to string of name of wave
    dc.l	TTxt206,TTxt55,TTxt239,TTxt440,TTxt640,TTxt879,TTxt985,TTxt1295,TTxt1759
    dc.l	STxt206,STxt55,STxt239,STxt440,STxt640,STxt879,STxt985,STxt1295,STxt1759

AudioPointers::	; Pointers to actual waveform
	dc.l	0,0,0,0
	dc.l	ROMAudio32ByteTriangle-ROMAudioWaves,ROMAudio32ByteTriangle-ROMAudioWaves
	dc.l	ROMAudio16ByteTriangle-ROMAudioWaves,ROMAudio16ByteTriangle-ROMAudioWaves,ROMAudio16ByteTriangle-ROMAudioWaves
	dc.l	ROMAudio64ByteSinus-ROMAudioWaves,ROMAudio64ByteSinus-ROMAudioWaves,ROMAudio64ByteSinus-ROMAudioWaves,ROMAudio64ByteSinus-ROMAudioWaves
	dc.l	ROMAudio32ByteSinus-ROMAudioWaves,ROMAudio32ByteSinus-ROMAudioWaves
	dc.l	ROMAudio16ByteSinus-ROMAudioWaves,ROMAudio16ByteSinus-ROMAudioWaves,ROMAudio16ByteSinus-ROMAudioWaves
AudioLen::	; Length of audio
	dc.w	32,32,32,32,16,16,8,8,8,32,32,32,32,16,16,8,8,8,8
AudioPer::	; Period (speed) of audio
	dc.w	2390,1007,185,126,173,126,225,159,129,2390,1007,185,126,173,126,225,159,129

SizeTxtPointer::
	dc.l	S8MB,S64k,S128k,S256k,S512k,S1MB,S2MB,S4MB
SizePointer::
	dc.l	$800000,$10000,$20000,$40000,$80000,$100000,$200000,$400000
ExtSizeTxtPointer::
	dc.l	S16MB,S32MB,S64MB,S128MB,S256MB,S512MB,S1GB,SRes
ExtSizePointer::
	dc.l	$1000000,$2000000,$4000000,$8000000,$10000000,$20000000,$40000000,$80000000


	EVEN

_MainMenuText::
MainMenuText::
	dc.b	"                              DiagROM "
    VERSION
	;EDITION
	dc.b	" - "
	incbin	"builddate.i"
	dc.b	$a
	dc.b	"                        By John (Chucky / The Gang) Hertell",$a,$a
	dc.b	"                                       MAIN MENU",$a,$a,0

AudioSimpleMenu::
       dc.l	AudioSimpleWaveItems,0
       dc.l	0
AudioSimpleWaveItems::
       dc.l	AudioSimpleWaveText,AudioSimpleWaveMenu1,AudioSimpleWaveMenu2,AudioSimpleWaveMenu3,AudioSimpleWaveMenu4,AudioSimpleWaveMenu5,AudioSimpleWaveMenu6,AudioSimpleWaveMenu7,AudioSimpleWaveMenu8,0,0
AudioSimpleWaveKeys::
       dc.b	"1","2","3","4","5","6","7","9",0
       EVEN
AudioSimpleWaveText::
       dc.b	2,"Simple Audiowavetest",0
AudioSimpleWaveMenu1::
       dc.b	"1 - Channel 1:",0
AudioSimpleWaveMenu2::
       dc.b	"2 - Channel 2:",0
AudioSimpleWaveMenu3::
       dc.b	"3 - Channel 3:",0
AudioSimpleWaveMenu4::
       dc.b	"4 - Channel 4:",0
AudioSimpleWaveMenu5::
       dc.b	"5 - Volume:",0
AudioSimpleWaveMenu6::
       dc.b	"6 - Waveform:",0
AudioSimpleWaveMenu7::
       dc.b	"7 - Filter:",0
AudioSimpleWaveMenu8::
       dc.b	"9 - AudioMenu",0


;-----------------------------------------------------------------------------------------------------------------------------------------------------------
;
; KEEP ASM STRINGS HERE
;
;-----------------------------------------------------------------------------------------------------------------------------------------------------------

_diagRomTxt::
	dc.b	12,27,"[0m",27,"[40m",27,"[37m"
	dc.b	"DiagROM Amiga Diagnostic by John Hertell. "
	VERSION
	dc.b " "
_BuiltdateTxt::
BuiltdateTxt::
	incbin	"builddate.i"
	dc.b $a,$d,0



		cnop 0,16


AudioSimpleVolTxt::
       dc.b	2,"Cursor left/right or left/right mousebutton to change volume",0
AudioModTxt::
       dc.b	2,"Play a Protracker module",$a,$a,0
AudioModCopyTxt::
       dc.b	"Copying moduledata from ROM to Chipmem: ",0
AudioModInitTxt::
       dc.b	"Initilize module: ",0

AudioModPlayTxt::
              ;12345678901234567890123456789012345678901234567890123456789012345678901234567890
       dc.b	2,"Starting to play music, Press any key for option (1,2,3,4,f,+,-,l,r)",$a,0
AudioModOptionTxt::	
       dc.b	$a,"         Channel 1:      Channel 2:      Channel 3:      Channel 4:    ",$a
       dc.b	"                  Audio F)ilter:       Mastervolume (+ -):   ",$a,$a,0
AudioModEndTxt::
AudioModName::
       dc.b	$a,"Modulename: ",0
AudioModInst::
       dc.b	$a,"Instruments:",$a,0

NoChiptxt::
       dc.b	$a,$d,"NO Chipmem detected",$a,$d,0
NotEnoughChipTxt::
       dc.b	"Not enough chipmem detected",$a,$a,0
Donetxt::
       dc.b	"Done",$a,0


TTxt206::	dc.b	"Triangle 20.6Hz",0
TTxt55::	dc.b	"Triangle 55Hz  ",0
TTxt239::	dc.b	"Triangle 239Hz ",0
TTxt440::	dc.b	"Triangle 440Hz ",0
TTxt640::	dc.b	"Triangle 640Hz ",0
TTxt879::	dc.b	"Triangle 879Hz ",0
TTxt985::	dc.b	"Triangle 985Hz ",0
TTxt1295::	dc.b	"Triangle 1295Hz",0
TTxt1759::	dc.b	"Triangle 1759Hz",0
STxt206::	dc.b	"Sinus 20.6Hz   ",0
STxt55::	dc.b	"Sinus 55Hz     ",0
STxt239::	dc.b	"Sinus 239Hz    ",0
STxt440::	dc.b	"Sinus 440Hz    ",0
STxt640::	dc.b	"Sinus 640Hz    ",0
STxt879::	dc.b	"Sinus 879Hz    ",0
STxt985::	dc.b	"Sinus 985Hz    ",0
STxt1295::	dc.b	"Sinus 1295Hz   ",0
STxt1759::	dc.b	"Siuns 1759Hz   ",0

AutoConfBoardsTxt::
	dc.b	$a,"Number of boards: ",0
AutoConfZ2Txt::
	dc.b	"Scanning Zorro II Area",$a,0
AutoConfZ3Txt::
	dc.b	"Scanning Zorro III Area",$a,0
AutoConfIllegalTxt::
	dc.b	$a,"  -- ILLEGAL CONFIGURATION, ZORROAREA OVERFLOW - SHUTTING DOWN CARD",$a,0
AutoConfAllTxt::
	dc.b	$a,"All boards done!",$a,0	
AutoConfBoardTxt::
	dc.b	$a,"Board #",0
AutoConfManuTxt::
	dc.b	$a,"  Manufacturer: ",0
AutoConfManuTxt2::
	dc.b	$a,"ID: ",0
AutoConfSerTxt::
	dc.b	"  Serialnumber: ",0
AutoConfZorTypeTxt::
	dc.b	$a,"     Zorrotype: ",0
AutoconfZorType2Txt::
	dc.b	" Zorro ",0
AutoConfLinkTxt::
	dc.b	"  Link to system free pool: ",0
AutoConfAutoBTxt::
	dc.b	"  Autoboot: ",0
AutoConfLinked2NextTxt::
	dc.b	$a,"     Linked to next board: ",0
AutoConfExtSizeTxt::
	dc.b	"  Extended size: ",0
AutoConfSizeTxt::
	dc.b	"  Size: ",0
AutoConfBufTxt::
	dc.b	$a,"  Autoconfigbuffer: ",0
AutoConfRamCardTxt::
	dc.b	$a,"    Zorro II Memory detected and assigned to: ",0
AutoConfRomCardTxt::
	dc.b	$a,"    Zorro II I/O detected and assigned to: ",0
AutoConfZ3CardTxt::
	dc.b	$a,"    Zorro III Card detected and assigned to: ",0
AutoConfEnableTxt::
	dc.b	$a,"Assign board? Y)es (LMB) N)o (RMB) (If possible) or ESC)Exit",$a,0
AutoConfToomuchTxt::
	dc.b	$a,"  ** ERRROR, looping autoconfig detected. (BUG!) exiting",$a,$a,0
II::
	dc.b	" II",0
III::
	dc.b	"III",0
SlashTxt::
	dc.b	"/",0
RAMTxt::
	dc.b	"RAM",0
IOTxt::
	dc.b	"I/O",0
StartTxt::
	dc.b	" Start: ",0
EndTxt::
	dc.b	" End: ",0
	EVEN
S8MB::
	dc.b	"8MB",0
S64k::
	dc.b	"64KB",0
S128k::
	dc.b	"128KB",0
S256k::
	dc.b	"256KB",0
S512k::
	dc.b	"512KB",0
S1MB::
	dc.b	"1MB",0
S2MB::
	dc.b	"2MB",0
S4MB::
	dc.b	"4MB",0
S16MB::
	dc.b	"16MB",0
S32MB::
	dc.b	"32MB",0
S64MB::
	dc.b	"64MB",0
S128MB::
	dc.b	"128MB",0
S256MB::
	dc.b	"256MB",0
S512MB::
	dc.b	"512MB",0
S1GB::
	dc.b	"1GB",0
SRes::
	dc.b	"RESERVED",0
Track::
	dc.b	"Track: ",0
Side::
	dc.b	"Side: ",0
Motor::
	dc.b	"Motor: ",0
RDY::
	dc.b	"Ready: ",0
UPPER::
	dc.b	"Upper",0
LOWER::
	dc.b	"Lower",0
ColonTxt::
	dc.b	" : ",0
GayleCheckMirrorTxt::
	dc.b	"Gayle test (built-in IDE Controller check)",$a,$d,$a,$d
	dc.b	"Checking for a chipset mirror: ",0
IDEInterruptCheck::
	dc.b	"    Checking if we have a pending IDE Interrupt.",$a,$d,0
IDEInterruptDetected::
	dc.b	"    IDE Interrupt Detected",$a,$d,0
IDEInterruptCleared::
	dc.b	"    IDE Interrupt Cleared at the drive",$a,$d,0
IDEInterruptChangedReading::
	dc.b	"    Reading Gayle IntChanged: ",0
IDEInterruptStatusReading::
	dc.b	"   Reading Gayle IntStatus: ",0
GayleMirrorTxt::
	dc.b	"Mirror Detected",$a,$d,0
GayleNoMirrorTxt::
	dc.b	"Mirror Not Detected",$a,$d,0
A600Txt::
	dc.b	" - A600 Gayle",0
A1200Txt::
	dc.b	" - A1200 Gayle",0
UnknownTxt::
	dc.b	" - Unknown Gayle",0
NoDiskTxt::
	dc.b	$a,$d,$a,$d,"No disk found",$a,$d,0
NoGayleTxt::
	dc.b	$a,$d,$a,$d,"No Gayle detected",$a,$d,0
GayleIDETxt::
	dc.b	"IDE Interface found (Running IDE Tests)",$a,$d,0
GayleNoIDETxt::
	dc.b	"NO IDE Interface found",$a,$d,0
GayleVerTxt::
	dc.b	"Reading Gayleversion: ",0
GayleRDYTxt::
	dc.b	"    Waiting for Drive RDY (Mask 0xc1): ",0
GayleIDERead::
	dc.b	"    Reading data from drive: ",0
IDESurfacesTxt::
	dc.b	"Surfaces: ",0
IDESectorsTxt::
	dc.b	" Sectors: ",0
IDECylindersTxt::
	dc.b	" Cylinders: ",0
IDEBlkSize::
	dc.b	" Blocksize: ",0
IDEUnitTxt::
	dc.b	"Unitname: ",0
TryTxt::
	dc.b	" Try: ",0
_diagRomCheckadrtxt::
		dc.b $a,$d,$a,$d,"Checking addressdata of ROM-Space",$a,$d,0
_dottxt::
	dc.b	".",0
_hometxt::
	dc.b	$d,27,"[0m",0
_Etxt::
		dc.b	27,"[31mE",27,"[0m",0
_Errortxt::
	dc.b	" ",27,"[31mERROR ",27,"[32m (D31->D0): ",0
_blockfoundtxt::
	dc.b	$a,$d,27,"[0mMemblock found between: $",0
_blockfound2txt::
	dc.b	" and $",0
_dashtxt::
	dc.b	27,"[32m-",0
_newlinetxt::
	dc.b	$a,$d,27,"[0m",0
_errtxt::
	dc.b	27,"[31mX",0
_adrtest::
	dc.b	$a,$d,"Doing addresstesting of area.",$a,$d,"Filling space with addressdata",$a,$d,0
_adrtest2::
	dc.b	$a,$d,"Comparing addresses to stored addressdata",$a,$d,0
_adrmemoktxt::
	dc.b	$a,$d,$a,$d,27,"[0mOK memoryblock between: $",0
_blockok::
	dc.b	$a,$d,27,"[32mBlock seems OK!",$a,$d,27,"[0m",0
_blockerr::
	dc.b	$a,$d,27,"[31mERROR!! ",27,"[0m Block had addresserrors, errormask: (A31->A0)",$a,$d,0
_disclaimer::
	dc.b	$a,$d,27,"[0mErrormask is an ESTIMATE and is not an exact pointer!",$a,$d,"  Only true of ADDRESS issues not things like RAS/CAS or memadr issues",0
_Initmousetxt::
	dc.b	$a,$d,"    Checking status of mousebuttons at power-on: ",$a,$d
	dc.b	"            ",0
_PostInitmousetxt::
	dc.b	$a,$d,"    Checking status of mousebuttons if same as power-on they will be ",27,"[31mdisabled",27,"[0m: ",$a,$d
	dc.b	"            ",0
_releasemousetxt::
	dc.b	$a,$d,"Release mousebuttons now or they will be tagged as STUCK and ignored!",0
_notenoughtxt::
	dc.b	$a,$d,27,"[31mNOT ENOUGH MEM IN BLOCK",27,"[0m Checking for more",$a,$d,$a,$d,0
_noram::
	dc.b	$a,$d,27,"[31mNOT ENOUGH CHIPMEM FOUND",27,"[0m",$a,$d,0
_noblockfoundtxt::
	dc.b	$a,$d,27,"[31mNO Block found",27,"[0m",$a,$d,0
_nochiptxt::
	dc.b	$a,$d,27,"[31mNo Chipmem found,",27,"[0m trying to find some nonautoconfig fastmem instead",$a,$d,0
_InitP1LMBtxt::
	dc.b	"P1LMB ",0
_InitP2LMBtxt::
	dc.b	"P2LMB ",0
_InitP1RMBtxt::
	dc.b	"P1RMB ",0
_InitP2RMBtxt::
	dc.b	"P2RMB ",0
_InitP1MMBtxt::
	dc.b	"P1MMB ",0
_InitP2MMBtxt::
	dc.b	"P2MMB ",0
_redtxt::
	dc.b	27,"[31m",0
_cleartxt::
	dc.b	27,"[0m",0
_startMemDetectTxt::
	dc.b	$a,$d,$a,$d,"Scan for usable Chipmem (!!NOTE THIS IS NOT A MEMORYTEST IT *IS* A SCAN)",$a,$d,$a,$d,0
_addrtxt::
	dc.b	"Addr $",0
_memoktxt::
	dc.b	27,"[32m OK",27,"[m, Number of working 64K blocks found: ",0
_beginrowtxt::
	dc.b	$d,0
_noramtxt::
	dc.b	" - Not found",$a,$d,0
_detmem::
	dc.b	"Trying to detect memory between $",0
_memdetected::
	dc.b	$a,$d,"   - Memory detected between $",0
_lmbtxt::
	dc.b	$a,$d,"LMB Pressed Disable screenoutput and use fastmem if available",$a,$d,0
_rmbtxt::
	dc.b	$a,$d,"RMB Pressed Using Start of block instead of end of block as workmem",$a,$d,0
_workspace::
	dc.b	$a,$d,$a,$d,"Workspace needed: $",0
_baseadr::
	dc.b	$a,$d,"Baseaddress located at: $",0
_stacktxt::
	dc.b	$a,$d,"Stack starts at: $",0
_stacksettxt::
	dc.b	$a,$d,"Setting stack to: $",0
_chipblocktxt::
	dc.b	$a,$d,"Chipmemblock starts at: $",0
_starttxt::
	dc.b	$a,$d,$a,$d,"Starting to use allocated RAM now",$a,$d,0
_clearworktxt::
	dc.b	$a,$d,"Clearing workspace",$a,$d,0
_checkovltxt::
	dc.b	$a,$d,$a,$d,"Checking if OVL works: ",0
_OKtxt::
	dc.b	27,"[32mOK",0
_FAILtxt::
	dc.b	27,"[31mFAILED",0
	EVEN
Decnumbers::
	dc.b "0",0,0,0
	dc.b "1",0,0,0
	dc.b "2",0,0,0
	dc.b "3",0,0,0
	dc.b "4",0,0,0
	dc.b "5",0,0,0
	dc.b "6",0,0,0
	dc.b "7",0,0,0
	dc.b "8",0,0,0
	dc.b "9",0,0,0
	dc.b "10",0,0
	dc.b "11",0,0
	dc.b "12",0,0
	dc.b "13",0,0
	dc.b "14",0,0
	dc.b "15",0,0
	dc.b "16",0,0
	dc.b "17",0,0
	dc.b "18",0,0
	dc.b "19",0,0
	dc.b "20",0,0
	dc.b "21",0,0
	dc.b "22",0,0
	dc.b "23",0,0
	dc.b "24",0,0
	dc.b "25",0,0
	dc.b "26",0,0
	dc.b "27",0,0
	dc.b "28",0,0
	dc.b "29",0,0
	dc.b "30",0,0
	dc.b "31",0,0
	dc.b "32",0,0
	dc.b "33",0,0
	dc.b "34",0,0
	dc.b "35",0,0
	dc.b "36",0,0
	dc.b "37",0,0
	dc.b "38",0,0
	dc.b "39",0,0
	dc.b "40",0,0
	dc.b "41",0,0
	dc.b "42",0,0
	dc.b "43",0,0
	dc.b "44",0,0
	dc.b "45",0,0
	dc.b "46",0,0
	dc.b "47",0,0
	dc.b "48",0,0
	dc.b "49",0,0
	EVEN																													
Hexnumbers::
	dc.b "00",0,0
	dc.b "01",0,0
	dc.b "02",0,0
	dc.b "03",0,0
	dc.b "04",0,0
	dc.b "05",0,0
	dc.b "06",0,0
	dc.b "07",0,0
	dc.b "08",0,0
	dc.b "09",0,0
	dc.b "0A",0,0
	dc.b "0B",0,0
	dc.b "0C",0,0
	dc.b "0D",0,0
	dc.b "0E",0,0
	dc.b "0F",0,0
	dc.b "10",0,0
	dc.b "11",0,0
	dc.b "12",0,0
	dc.b "13",0,0
	dc.b "14",0,0
	dc.b "15",0,0
	dc.b "16",0,0
	dc.b "17",0,0
	dc.b "18",0,0
	dc.b "19",0,0
	dc.b "1A",0,0
	dc.b "1B",0,0
	dc.b "1C",0,0
	dc.b "1D",0,0
	dc.b "1E",0,0
	dc.b "1F",0,0
	dc.b "20",0,0
	dc.b "21",0,0
	dc.b "22",0,0
	dc.b "23",0,0
	dc.b "24",0,0
	dc.b "25",0,0
	dc.b "26",0,0
	dc.b "27",0,0
	dc.b "28",0,0
	dc.b "29",0,0
	dc.b "2A",0,0
	dc.b "2B",0,0
	dc.b "2C",0,0
	dc.b "2D",0,0
	dc.b "2E",0,0
	dc.b "2F",0,0
	dc.b "30",0,0
	dc.b "31",0,0
	dc.b "32",0,0
	dc.b "33",0,0
	dc.b "34",0,0
	dc.b "35",0,0
	dc.b "36",0,0
	dc.b "37",0,0
	dc.b "38",0,0
	dc.b "39",0,0
	dc.b "3A",0,0
	dc.b "3B",0,0
	dc.b "3C",0,0
	dc.b "3D",0,0
	dc.b "3E",0,0
	dc.b "3F",0,0
	dc.b "40",0,0
	dc.b "41",0,0
	dc.b "42",0,0
	dc.b "43",0,0
	dc.b "44",0,0
	dc.b "45",0,0
	dc.b "46",0,0
	dc.b "47",0,0
	dc.b "48",0,0
	dc.b "49",0,0
	dc.b "4A",0,0
	dc.b "4B",0,0
	dc.b "4C",0,0
	dc.b "4D",0,0
	dc.b "4E",0,0
	dc.b "4F",0,0
	dc.b "50",0,0
	dc.b "51",0,0
	dc.b "52",0,0
	dc.b "53",0,0
	dc.b "54",0,0
	dc.b "55",0,0
	dc.b "56",0,0
	dc.b "57",0,0
	dc.b "58",0,0
	dc.b "59",0,0
	dc.b "5A",0,0
	dc.b "5B",0,0
	dc.b "5C",0,0
	dc.b "5D",0,0
	dc.b "5E",0,0
	dc.b "5F",0,0
	dc.b "60",0,0
	dc.b "61",0,0
	dc.b "62",0,0
	dc.b "63",0,0
	dc.b "64",0,0
	dc.b "65",0,0
	dc.b "66",0,0
	dc.b "67",0,0
	dc.b "68",0,0
	dc.b "69",0,0
	dc.b "6A",0,0
	dc.b "6B",0,0
	dc.b "6C",0,0
	dc.b "6D",0,0
	dc.b "6E",0,0
	dc.b "6F",0,0
	dc.b "70",0,0
	dc.b "71",0,0
	dc.b "72",0,0
	dc.b "73",0,0
	dc.b "74",0,0
	dc.b "75",0,0
	dc.b "76",0,0
	dc.b "77",0,0
	dc.b "78",0,0
	dc.b "79",0,0
	dc.b "7A",0,0
	dc.b "7B",0,0
	dc.b "7C",0,0
	dc.b "7D",0,0
	dc.b "7E",0,0
	dc.b "7F",0,0
	dc.b "80",0,0
	dc.b "81",0,0
	dc.b "82",0,0
	dc.b "83",0,0
	dc.b "84",0,0
	dc.b "85",0,0
	dc.b "86",0,0
	dc.b "87",0,0
	dc.b "88",0,0
	dc.b "89",0,0
	dc.b "8A",0,0
	dc.b "8B",0,0
	dc.b "8C",0,0
	dc.b "8D",0,0
	dc.b "8E",0,0
	dc.b "8F",0,0
	dc.b "90",0,0
	dc.b "91",0,0
	dc.b "92",0,0
	dc.b "93",0,0
	dc.b "94",0,0
	dc.b "95",0,0
	dc.b "96",0,0
	dc.b "97",0,0
	dc.b "98",0,0
	dc.b "99",0,0
	dc.b "9A",0,0
	dc.b "9B",0,0
	dc.b "9C",0,0
	dc.b "9D",0,0
	dc.b "9E",0,0
	dc.b "9F",0,0
	dc.b "A0",0,0
	dc.b "A1",0,0
	dc.b "A2",0,0
	dc.b "A3",0,0
	dc.b "A4",0,0
	dc.b "A5",0,0
	dc.b "A6",0,0
	dc.b "A7",0,0
	dc.b "A8",0,0
	dc.b "A9",0,0
	dc.b "AA",0,0
	dc.b "AB",0,0
	dc.b "AC",0,0
	dc.b "AD",0,0
	dc.b "AE",0,0
	dc.b "AF",0,0
	dc.b "B0",0,0
	dc.b "B1",0,0
	dc.b "B2",0,0
	dc.b "B3",0,0
	dc.b "B4",0,0
	dc.b "B5",0,0
	dc.b "B6",0,0
	dc.b "B7",0,0
	dc.b "B8",0,0
	dc.b "B9",0,0
	dc.b "BA",0,0
	dc.b "BB",0,0
	dc.b "BC",0,0
	dc.b "BD",0,0
	dc.b "BE",0,0
	dc.b "BF",0,0
	dc.b "C0",0,0
	dc.b "C1",0,0
	dc.b "C2",0,0
	dc.b "C3",0,0
	dc.b "C4",0,0
	dc.b "C5",0,0
	dc.b "C6",0,0
	dc.b "C7",0,0
	dc.b "C8",0,0
	dc.b "C9",0,0
	dc.b "CA",0,0
	dc.b "CB",0,0
	dc.b "CC",0,0
	dc.b "CD",0,0
	dc.b "CE",0,0
	dc.b "CF",0,0
	dc.b "D0",0,0
	dc.b "D1",0,0
	dc.b "D2",0,0
	dc.b "D3",0,0
	dc.b "D4",0,0
	dc.b "D5",0,0
	dc.b "D6",0,0
	dc.b "D7",0,0
	dc.b "D8",0,0
	dc.b "D9",0,0
	dc.b "DA",0,0
	dc.b "DB",0,0
	dc.b "DC",0,0
	dc.b "DD",0,0
	dc.b "DE",0,0
	dc.b "DF",0,0
	dc.b "E0",0,0
	dc.b "E1",0,0
	dc.b "E2",0,0
	dc.b "E3",0,0
	dc.b "E4",0,0
	dc.b "E5",0,0
	dc.b "E6",0,0
	dc.b "E7",0,0
	dc.b "E8",0,0
	dc.b "E9",0,0
	dc.b "EA",0,0
	dc.b "EB",0,0
	dc.b "EC",0,0
	dc.b "ED",0,0
	dc.b "EE",0,0
	dc.b "EF",0,0
	dc.b "F0",0,0
	dc.b "F1",0,0
	dc.b "F2",0,0
	dc.b "F3",0,0
	dc.b "F4",0,0
	dc.b "F5",0,0
	dc.b "F6",0,0
	dc.b "F7",0,0
	dc.b "F8",0,0
	dc.b "F9",0,0
	dc.b "FA",0,0
	dc.b "FB",0,0
	dc.b "FC",0,0
	dc.b "FD",0,0
	dc.b "FE",0,0
	dc.b "FF",0,0

SpaceTxt::
	dc.b	" ",0
UnmappedByteTxt::
	dc.b	"xx",0
UnmappedBinTxt::
	dc.b	"xxxxxxxx",0
CPUString::	dc.b	"68000 ",0,"68010 ",0,"68EC20",0,"68020 ",0,"68EC30",0,"68030 ",0,"68EC40",0,"68LC40",0,"68040 ",0,"68EC60",0,"68LC60",0,"68060 ",0,"68FAIL",0,"68???? ",0,"NOCHIP",0
FPUString::	dc.b	"NONE ",0,"68881",0,"68882",0,"68040",0,"68060",0
PCRFlagsTxt::
	dc.b	$a,"PCR Registerflags: ",0
SSPErrorTxt::
	dc.b	2,"oOoooops Something went borked",0
BusErrorTxt::
	dc.b	2,"BusError Detected",0
AddressErrorTxt::
	dc.b	2,"AddressError Detected",0
IllegalErrorTxt::
	dc.b	2,"Illegal Instruction Detected",0
DivByZeroTxt::
	dc.b	2,"Division by Zero Detected",0
ChkInstTxt::
	dc.b	2,"Chk Inst Detected",0
TrapVTxt::
	dc.b	2,"Trap V Detected",0
PrivViolTxt::
	dc.b	2,"Privilige Violation Detected",0
TraceTxt::
	dc.b	2,"Trace Detected",0
UnImplInstrTxt::
	dc.b	2,"Unimplemented instruction Detected",0
TrapTxt::
	dc.b	2,"TRAP Detected",0
AnyKeyMouseTxt::
	dc.b	2,"Press any key/mouse to continue",0
DebugROM::
	dc.b	"Is $1114 readable at addr $0 (ROM still at $0): ",0
DebugROM2::	
	dc.b	"Is $4143 readable at addr $a80004 (DeMoN ROM addr): ",0
DebugROM3::
	dc.b	$a,"Is $1111 readable at addr $f00000 (expansion ROM addr): ",0
YES::
_YES::
	dc.b	"YES",0
NO::
_NO::
	dc.b	"NO ",0
REVTxt::
	dc.b	" Rev: ",0
NOTCHECKED::
	dc.b	"NOT CHECKED",0
DividerTxt::
	dc.b	"--------------------------------------------------------------------------------",0
EmptyRowTxt::
	dc.b	"                                                                                ",0
ON::
	dc.b	"ON ",0
OFF::
	dc.b	"OFF",0
_UnderDevTxt::
UnderDevTxt::
	dc.b	2,"This function is under development, output can be weird, strange and false",$a,$d,$a,$d,0
GFXtestNoSerial::
	dc.b	$a,$d,$a,$d,"GRAPHICTEST IN ACTION, Serialoutput is not possible during test",$a,$d,$a,$d,0
GFXtestRasterTxt::
	dc.b	2,"CPU Busywaiting for raster, flicker is normal.",$a,0
GFXtestRasterTxt2::
	dc.b	2,"As testing keys/serial etc takes too much time.",0
DDETECTED::
       dc.b	" DETECTED",$a,$d,0
DETECTED::
_DETECTED::
       dc.b	27,"[32mDETECTED",27,"[0m",0
SFAILED::
_SFAILED::
       dc.b	27,"[31mFAILED",27,"[0m",0
NewLineTxt::
_NewLineTxt::
       dc.b	$a,$d,0
SystemHaltedTxt::
	dc.b	$a,$d,$a,$d,27,"[31m --  ERROR  --  NO MEMORY FOUND SYSTEM HALTED - CANNOT CONTINUE!",0
KB::
_KB::
       dc.b	"kB",0
InitCOP1LCH::
	dc.b	"    Set Start of copper (COP1LCH $dff080): ",0
InitCOPJMP1::
	dc.b	"    Starting Copper (COPJMP1 $dff088): ",0
InitDMACON::
	dc.b	"    Set all DMA enablebits (DMACON $dff096) to Enabled: ",0
InitBEAMCON0::
	dc.b	"    Set Beam Conter control register to 32 (PAL) (BEAMCON0 $dff1dc): ",0
InitDONEtxt::
	dc.b	"Done",$a,$d,0
MinusTxt::
_MinusTxt::
	dc.b	" - ",0
InitTxt::
_InitTxt::
	dc.b	"Amiga DiagROM "
	VERSION
	dc.b	" - By John (Chucky/The Gang) Hertell - "
	incbin	"builddate.i"
	dc.b	$a,$d,$a,$d,0


	;12345678901234567890123456789012345678901234567890123456789012345678901234567890


       
FAILED::
	dc.b	"FAILED",0

ms::
	dc.b	"ms",0      
ticks::
	dc.b	" Ticks",0

KeyBoardTestText::
	dc.b	2,"Keyboardtest ESC or mouse to exit",$a,$a,0
KeyBoardTestCodeTxt::
	dc.b	"Current Scancode read from Keyboardbuffer:      Keyboardcode:      Char: ",$a,0
KeyBoardTestCodeTxt2::
	dc.b	"Scancode binary:           HEX:      Keyboardcode binary:           HEX: ",0

_StatusLine::
StatusLine::
	dc.b	"Serial: ",1,1,1,1,1," BPS - CPU: ",1,1,1,1,1,"  - Chip: ",1,1,1,1,1,1," - kBFast: ",1,1,1,1,1,1," Base: ",0

MemtestDetChipTxt::
	dc.b	2,"Checking detected chipmem",0
MemtestExtChipTxt::
	dc.b	2,"Checking full Chipmemarea until 2MB or Shadow-Memory is detected",0
MemtestExtMBMemTxt::
	dc.b	"Scanning for memory on all fastmem-areas (no autoconfig mem will be scanned)",0
MemtestManualTxt::
	dc.b	"                              Manual memoryscan",$a,$a
	dc.b	"Here you can enter a manual value of memoryadress to test, but please remember",$a
	dc.b	"that only NON Autoconfig memory will be possible to test. and if you select an",$a
	dc.b	"illegal area your machine might behave strange/crash etc.",$a,$a,"You are on your own!",$a,$a
	dc.b	"YOU HAVE BEEN WARNED!!!",$a,$a,$a
	dc.b	"Pressing a mousebutton or ESC cancels this screen",$a,$a
	dc.b	"Please enter startaddress to check from: $",0
MemtestManualEndTxt::
	dc.b	$a,$a,$a,"Please enter end address to check to: $",0
MemtestManualBlockTxt::
	dc.b	$a,$a,$a,"Please enter how many longwords to step to next test: ",0
CheckMemCancelled::
	dc.b	"Memtest cancelled due to: ",0
CheckMemNo::
	dc.b	"Memorypass:            OK Passes:            With error:",0
CheckMemRangeTxt::
	dc.b	"Checking memory from ",1,1,1,1,1,1,1,1,1," to ",1,1,1,1,1,1,1,1,1," - Press any key/mousebutton to stop",0
CheckMemCheckAdrTxt::
	dc.b	"Checking Address:",1,1,1,1,1,1,1,1,1,1,1,1,0
CheckMemStepSizeTxt::
	dc.b	"Bytes between tests: ",0
CheckMemBitErrsTxt::
	dc.b	"             33222222  22221111  11111100  00000000",$a
	dc.b	"             10987654  32109876  54321098  76543210",$a,0

CheckMem16bitTxt::
	dc.b	"On 16 bit system, high 16 bit is same as low 16 bit",$a,0
CheckMemAdrErrTxt::
	dc.b	"   Errors marks bits that MIGHT be bad. CAN be other bits/errors ESTIMATE ONLY",0
CheckMemDBitErrorsTxt::
	dc.b	"Data Errors: ",0
CheckMemABitErrorsTxt::
	dc.b	$a,"ADDR Errors: ",0
CheckMemCheckedTxt::
	dc.b	"Checked memory: ",0
CheckMemUsableTxt::
	dc.b	"Usable memory: ",0	
CheckMemNonUsableTxt::
	dc.b	"NONUsable memory: ",0
CheckMem24bitTxt::
	dc.b	" - Issue with new memoryblock to test starting at: ",0
CheckMem24bitTxt2::
	dc.b	"Data mirrors to 24bit area, skipping block as it isn't real",0
CheckMemFastModeTxt::
	dc.b	"    ---   Running in Fast-Scan mode!",$a
	dc.b	"Only one longword every 1k block is tested and no errors reported",$a
	dc.b	"Result can be aproximate! No shadowmem tests! Used to scan for memoryareas",$a
	dc.b	"Dead block = ALL bits checked failed, most likly no mem at all",$a
	dc.b	"Bad block = Some bits works, most likly bad memory with biterrors",0	
CheckMemNumErrTxt::
	dc.b	"Number of errors:",0
CheckMemCodeAreaTxt::
	dc.b	"Codearea (Will be ignored in test): ",0
CheckMemWorkAreaTxt::
	dc.b	"Workarea (Will be ignored in test): ",0
CheckMemGoodTxt::
	dc.b	"Good Block start at ",0
CheckMemEndAtTxt::
	dc.b	" and ends at ",0
CheckMemSizeOfTxt::
	dc.b	" with a size of ",0
CheckMemBadTxt::
	dc.b	"Bad Block start at ",0
CheckMemGoodBlockTxt::
	dc.b	"  - Doing addresserrorcheck of 'good' block before accepting it!",0
CheckMemAdrFillTxt::
	dc.b	"Filling area with addressdata       ",0
CheckMemAdrCheckTxt::
	dc.b	"Checking area for same addressdata  ",0
;CheckMemAdrEndTxt:
	dc.b	"Addresserror ends, was between: ",0
CheckMemDeadTxt::
	dc.b	"Dead Block start at ",0
CheckMemEditTxt::
	dc.b	"  Manual Memoryedit. BE WARNED, EVERYTHING HAPPENS IN REALTIME! NO PROTECTION!",$a
	dc.b	"G)oto address  R)efresh  H)Cache:      ESC)Main Menu   Q/Z Pdup/down  X)ecute",$a,0
CheckMemEditGotoTxt::
	dc.b	"Enter address to dump memory from: $",0
CheckMemExecuteTxt::
	dc.b	"Execute from ",0
CheckMemExecuteTxt2::
	dc.b	", Are you sure? (y/n)",0

CheckMemAdrTxt::
	dc.b	"Current address: ",0
CheckMemBinaryTxt::
	dc.b	"Current byte in binary: ",0
MousePressTxt::
	dc.b	"Mousebutton pressed",0
KeyPressTxt::
	dc.b	"Keyboard pressed",0
SerialPressTxt::
	dc.b	"Serial input",0
OtherPressTxt::
	dc.b	"HUH!? no idea!",0
RamAdrErrTxt::
	dc.b	"There was addresserrors. GUESSING those addressbits needs a check:",0
RamAdrErrSkipTxt::
	dc.b	"    Block marked as BAD!",0
OK::
	dc.b	"OK",0
SpacesTxt::
	dc.b	"  ",0
TenSpacesTxt::
	dc.b	"          ",0
DetMem::
	dc.b	"Detected ",0
DetOfmem::
	dc.b	" of memory between: ",0
MB::
	dc.b	"MB",0
Det24bittxt::
	dc.b	$a,"Detecting memory in the 24-bit address-space",$a,$a,0
Det32bittxt::
	dc.b	$a,"Detecting memory in the 32-bit address-space",$a,$a,0
No32bittxt::
	dc.b	$a,"Your CPU does not allow 32-bit addressing, Skipping",$a,$a,0
Totmemtxt::
	dc.b	$a,$a,"Total amount of memory detected: ",0
EndMemTxt::
	dc.b	"End of memorydetection",$a,0



SystemInfoTxt::
       dc.b	2,"Information of this machine:",$a,$a,0
SystemInfoHWTxt::
       dc.b	2,"Dump of all readable Custom Chipset HW Registers:",$a,0
WorkTxt::
       dc.b	"Workmem: ",0
WorkSizeTxt::
       dc.b	" Size: ",0
RomSizeTxt::
       dc.b	"   ROM size: ",0
WorkOrderTxt::
       dc.b	"  Order: ",0
StartTxt2::
       dc.b	"Start",0
EndTxt2::
       dc.b	"End",0
ChipTxt::
       dc.b	$a,"Chipmem workarea: ",0
FastTxt::
       dc.b	" Fastmem workarea: ",0
FlagTxt::
       dc.b	$a,"                   -----CPUID-----| CPURev|E*****DE",0
StuckButtons::
       dc.b	$a,$d,"Stuck buttons & keys etc at boot: ",0
InitP1LMBtxt::
       dc.b	"P1LMB ",0
InitP2LMBtxt::
       dc.b	"P2LMB ",0
InitP1RMBtxt::
       dc.b	"P1RMB ",0
InitP2RMBtxt::
       dc.b	"P2RMB ",0
InitP1MMBtxt::
       dc.b	"P1RMB ",0
InitP2MMBtxt::
       dc.b	"P2RMB ",0
BadPaulaTXT::
       dc.b	"BADPAULA",0
OvlErrTxt::
       dc.b	"OVLERROR",0
NONE::
       dc.b	"NONE",0
Space3::
       dc.b	"   ",0
BLTDDATTxt::
       dc.b	"BLTDDAT ($dff000): ",0
DMACONRTxt::
	dc.b	"DMACONR  ($dff002): ",0
VPOSRTxt::
	dc.b	"VPOSR   ($dff004): ",0
VHPOSRTxt::
	dc.b	"VHPOSR  ($dff006): ",0
DSKDATRTxt::
	dc.b	"DSKDATR  ($dff008): ",0
JOY0DATTxt::
	dc.b	"JOY0DAT ($dff00a): ",0
POT0DATTxt::
	dc.b	"POT0DAT ($dff012): ",0
POT1DATTxt::
	dc.b	"POT1DAT  ($dff014): ",0
POTINPTxt::
	dc.b	"POTINP  ($dff016): ",0
SERDATRTxt::
	dc.b	"SERDATR ($dff018): ",0
DSKBYTRTxt::
	dc.b	"DSKBYTR  ($dff01a): ",0
INTENARTxt::
	dc.b	"INTENAR ($dff01c): ",0
INTREQRTxt::
	dc.b	"INTREQR ($dff01e): ",0
DENISEIDTxt::
	dc.b	"DENISEID ($dff07c): ",0
HHPOSRTxt::
	dc.b	"HHPOSR  ($dff1dc): ",0
FiveSpacesTxt::
	dc.b	"     ",0
RTCByteTxt::
	dc.b	"Raw RTC data in hex:",$a,0
RTCBitTxt::
	dc.b	"Raw RTC data in binary:",$a,0
RTCRicoh::
	dc.b	"Ricoh Chipset output:",$a,0
RTCOKI::
	dc.b	"OKI Chipset output:",$a,0
RTCadjust1::
	dc.b	"Number of frames during 1 sec RTC test    (50 = PAL, 60 = NTSC): ",$a,0
RTCadjust10::
	dc.b	"Number of frames during 10 sec RTC test (500 = PAL, 600 = NTSC): ",$a,0
RTCIrq::
	dc.b	2,"Press space/left mouse to enable IRQ Timing for RTC Adjusting",$a,0
RTCIrq2::
	dc.b	2,"Requires working IRQ3 Interrupt.  Both mouse to exit (or ESC)",0
       EVEN
RTCMonth::
	dc.b	"Jan",0
	dc.b	"Feb",0
	dc.b	"Mar",0
	dc.b	"Apr",0
	dc.b	"May",0
	dc.b	"Jun",0
	dc.b	"Jul",0
	dc.b	"Aug",0
	dc.b	"Sep",0
	dc.b	"Oct",0
	dc.b	"Nov",0
	dc.b	"Dec",0
	dc.b	"BAD",0
RTCDay::
	dc.b	"   Sunday",0
	dc.b	"   Monday",0
	dc.b	"  Tuesday",0
	dc.b	"Wednesday",0
	dc.b	" Thursday",0
	dc.b	"   Friday",0
	dc.b	" Saturday",0	

ShowMemAdrTxt::
	dc.b	2,"Constantly monitor memaddress quit with buttonpress",$a,0
ShowMemAdrTxt2::
	dc.b	2,"Only useful for dev of hardware not as a functiontest",$a,0
ShowMemAdrTxt3::
	dc.b	$a,"Memoryaddress to monitor: $",0
ShowMemTypeTxt::
	dc.b	$a,"B)yte, W)ord or L)ongword (other quit)",0
ShowMemTxt::
	dc.b	"Monitoring content of address: ",0
ByteTxt::
	dc.b 	"Byte",0
WordTxt::
	dc.b	"Word",0
LongWordTxt::
	dc.b	"Longword",0
AboutTxt::
	dc.b	2,"About DiagROM",0
AboutTxt2::
	dc.b	$a,$a,"Coding by: John 'Chucky' Hertell",$a,$a
	dc.b	"Small code-example help from Stephen Leary, HighPuff, Erique",$a,$a
	dc.b	"          IMPORTANT ABOUT THIS TOOL! also: http://www.diagrom.com",$a,$a
	dc.b	"It is delivered AS-IS! No Warranty!  Mail suggestions to chucky@thegang.nu",$a,$a
	dc.b	"This is a tool for people with technical know-how of the Amiga system and it",$a
	dc.b	"will not give a pointer saying 'Chip XX is dead', So it is not for people who",$a
	dc.b	"randomly just swap chips, you need to do a proper diagnose with this tool",$a,$a
	dc.b	"However I hope you have use of this program and do please send me a mail",$a
	dc.b	"telling what you like and what you do NOT like in it",$a,$a
	dc.b	"I love all kind of suggestions possible also if you have code-examples how to",$a
	dc.b	"detect different issues etc, PLEASE contact me",$a,$a
	dc.b	"Some good-to-know facts: Pressing mousebuttons at powerup (and release after a",$a
	dc.b	"short while (or it will be mistaken as stuck and will be ignored)",$a,$a
	dc.b	"Mouseport 1: Left mouse, Disable screen output, if fastmem found use it",$a
	dc.b	"             Right mouse, Instead of using end of mem as work, use start",$a,$a
	dc.b	"Serial output HIGHLY recommended: 9600 BPS, 8N1, No handshaking used!",$a,$a
	dc.b	"Press any key or button!",0


PortParTest::
	dc.b	2,"Parallelport tests",$a,$a,0
PortParTest1::
	dc.b	"To start paralleltest, make sure loopback is connected and press",$a
	dc.b	"any key to start, Press ESC or Right mouse to exit!",$a,$a,0
PortParTest2::
	dc.b	"Build a loopback adapter: Connect 1-10,2-3,4-5,6-7,9-11,8-12-13",$a
	dc.b	"14[+5V] -> LED+270ohm -> 18[GND] (LED will be bright if +5V gives power!)",$a,0
	
PortParTest3::
	dc.b	$a,"Test is running, any button to exit!",0
PortParTest12::
	dc.b	$a,"Testing Bit 1->2: ",0
PortParTest21::
	dc.b	$a,"Testing Bit 2->1: ",0
PortParTest34::
	dc.b	$a,"Testing Bit 3->4: ",0
PortParTest43::
	dc.b	$a,"Testing Bit 4->3: ",0
PortParTest56::
	dc.b	$a,"Testing Bit 5->6: ",0
PortParTest65::
	dc.b	$a,"Testing Bit 6->5: ",0
PortParTest7p::
	dc.b	$a,"Testing Bit 7->Paper out: ",0
PortParTest7s::
	dc.b	$a,"Testing Bit 7->Select: ",0
PortParTestp7::
	dc.b	$a,"Testing Paper out->Bit 7: ",0
PortParTests7::
	dc.b	$a,"Testing Select->Bit 7: ",0
PortParTest8b::
	dc.b	$a,"Testing Bit 8->Busy: ",0
PortParTestb8::
	dc.b	$a,"Testing Busy->Bit 8: ",0
PassTxt::
	dc.b	" Pass: ",0
OOK::
	dc.b	" "	; Combined with next will generate a space before OK. nothing between here
SOK::
	dc.b	27,"[32mOK",27,"[0m",0
BAD::
	dc.b	"BAD",0
PortSerTest::
	dc.b	2,"Serialport tests",$a,$a,0
PortSerTest1::
	dc.b	"To start serialtest, make sure loopback is connected and press",$a
	dc.b	"any key to start, This means if you are using serialconsole",$a
	dc.b	"you need to change that cable to a loopback adapter and not use",$a
	dc.b	"Serialport for controlling DiagROM!",$a,$a
	dc.b	"Press ESC or Right mouse to exit!",$a,$a,0
PortSerTest2::
	dc.b	"Build a loopback adapter: Connect 2-3, 4-5-6, 8-20-22",$a
	dc.b	"9[+12V] -> LED+1Kohm -> 7[GND]",$a
	dc.b	"7[GND] -> LED+1Kohm -> 10[-12V]",$a
	dc.b	"LED will be bright if +12 and -12V gives power",$a,0

PortSerBps::
	dc.b	"   BPS: ",0
PortSerTest3::
	dc.b	$a,$a,"Testing sending a 60 bytes test, number of correct received chars:        ",0
PortSerTestB45::
	dc.b	$a,"Testing pin 4 (RTS) to pin 5 (CTS):",0
PortSerTestB46::
	dc.b	$a,"Testing pin 4 (RTS) to pin 6 (DSR):",0
PortSerTestB208::
	dc.b	$a,"Testing pin 20 (DTR) to pin 8 (CD):",0

PortSerString::
	;	 123	456789012345678901234567890123456789012345678901234567890"
	dc.b	"This is a serialporttest for loopbackadapter! NOT Console!",$a,$d,0
PortJoyTest::
	dc.b	2,"Joystickport tests",$a,$a,0
PortJoyTest1::
	dc.b	2,"Dumping data of hardwareregisters:",$a,$a,0
PortJoyTestHW1::
	dc.b	2,"JOY0DAT ($DFF00A):       BIN:                 ",$a,0
PortJoyTestHW2::
	dc.b	2,"JOY1DAT ($DFF00C):       BIN:                 ",$a,0
PortJoyTestHW3::
	dc.b	2,"POT0DAT ($DFF012):       BIN:                 ",$a,0
PortJoyTestHW4::
	dc.b	2,"POT1DAT ($DFF014):       BIN:                 ",$a,0
PortJoyTestHW5::
	dc.b	2,"POTINP  ($DFF016):       BIN:                 ",$a,0
PortJoyTestHW6::
	dc.b	2,"CIAAPRA ($BFE001):       BIN:                 ",$a,0
PortJoyTest2::
	dc.b	2,"Joystick positions",$a,$a,0
PortJoyTest3::
	dc.b	2,"PORT0                               PORT1",0
PortJoyTestExitTxt::
	dc.b	2,"Exit with both mousebuttons or ESC",0
DOWN::
	dc.b	"DOWN",0
UP::
	dc.b	"UP  ",0
LEFT::
	dc.b	"LEFT",0
RIGHT::
	dc.b	"RIGHT",0
FIRE::
	dc.b	"FIRE",0
TF1260Txt::
	dc.b	2,"TF360 / TF1260 Diagnose",0
TF1260ControllerTxt::
	dc.b	$a,$a," - TF Controller: ",0
TF1260MemTxt::
	dc.b	$a," - TF Memory: ",0
TF1260NotTxt::
	dc.b	$a,$a,"NO TF360/1260 Found, Edit not possible",$a,0
TF1260AutoConfNotTxt::
	dc.b	"Autoconfig isn't done. Doing a scan now",$a,0
NOT::
	dc.b	"NOT",0

DETECTEDTxt::
	dc.b	" DETECTED",0

EVEN


