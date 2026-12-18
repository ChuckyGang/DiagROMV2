#pragma once
#include "globalvars.h"
#include <stddef.h>
#include "platform.h"
#include "regs.h"
#include <hardware/cia.h>

#define CIAA  ((volatile struct CIA *)0xbfe001)
#define CIAB  ((volatile struct CIA *)0xbfd000)
register volatile struct GlobalVars* globals __asm("a6");         // globals is always available via a6
// VARS (a6 globals parameter) is defined in regs.h
#define RED 1
#define GREEN 2
#define YELLOW 3
#define BLUE 4
#define PURPLE 5
#define CYAN 6
#define WHITE 7
#define R_RED 8
#define R_GREEN 9
#define R_YELLOW 10
#define R_BLUE 11
#define R_PURPLE 12
#define R_CYAN 13
#define R_WHITE 14


void getHWReg(void);
void readSerial();
void rs232_out(char character REG("d0")) STK(rs232_out);
void sendSerial(char *string REG("a0")) STK(sendSerial);
void initSerial();
void putChar(char character REG("d0"), uint8_t color REG("d1"), uint8_t xPos REG("d2"), uint8_t yPos REG("d3")) STK(putChar);
void clearScreen();
void setPos(uint32_t xPos REG("d0"), uint32_t yPos REG("d1")) STK(setPos);
char *binDec(int32_t value);
void clearScreen();
void printChar(char character REG("d0"), uint8_t color REG("d1")) STK(printChar);
void printCharNewLine();
void clearInput();
uint8_t getChar(void);
void waitShort(void);
void getSerial(void);
uint8_t getCharSerial(void);
uint8_t getKey(void);
uint8_t getCharKey(void);
uint32_t getMouseData(void);
uint32_t getInput(void);

// Below is defintions for ASM code
void print(char *string REG("a0"), uint8_t color REG("d1")) STK(print);
void GetInput();
char *binHex(uint32_t value REG("d0")) STK(binHex);
char *binHexByte(uint32_t value REG("d0")) STK(binHexByte);
char *binHexWord(uint32_t value REG("d0")) STK(binHexWord);
char *binString(uint32_t value REG("d0")) STK(binString);
char* GetChip(int value REG("d0")) ASMFN(GetChip);
uint32_t getChip(uint32_t size REG("d0")) STK(getChip);    // returns 0=no chip, 1=not enough, else address
void *getMemory(uint32_t size REG("d0")) STK(getMemory);
void waitLong(void);
void deleteLine(uint8_t line REG("d0")) STK(deleteLine);
void runCode(void *routine REG("a0"), uint32_t length REG("d0")) STK(runCode);
int32_t inputHexNum(void *defaultAddr REG("a0")) STK(inputHexNum);
int32_t inputDecNum(uint32_t defaultVal REG("a0")) STK(inputDecNum);
uint32_t hexBin(char *string);
char* bindec(int value REG("d0")) ASMFN(bindec);
uint32_t decBin(char *string);
void CIALevTst();
void RTEcode();
int setBit(int value, int bit);
int clearBit(int value, int bit);
void ClearBuffer();
void WaitButton(void);

void convertKey(uint8_t keycode REG("d0"), uint8_t *keymap REG("a0"), uint8_t *keymapShifted REG("a1")) STK(convertKey);
void PrintCPU(void);
void debugScreen(void);
void errorScreenC(char *errorTitle REG("a0")) STK(errorScreenC);
int toggleBit(int value, int bit);
void initIRQ3(int code);
void DisableCache();
void EnableCache();
void GetSerial();
void StartECLK();
int read_eclk();
int get_eclk_freq();
int get_tod_freq();
void StartTOD();
void SetMenuCopper();
void setMenuCopper(void);
void scrollScreen();

// initcode.c
void initCode(void);
void copyToChip(void);
void clearSerial(void);
void clearScreenNoSerial(void);
int  realLoopbackTest(char testChar REG("d0")) STK(realLoopbackTest);
void romChecksum(void);
void PAUSEC();
void Log(char *string,int value);
uint8_t getHex(uint8_t c REG("d0")) STK(getHex);
uint8_t getDec(uint8_t c REG("d0")) STK(getDec);
uint32_t strLen(char *str REG("a0")) STK(strLen);
void sameRow(void);
void defaultVars(void);
void devPrint(void);
uint8_t hexByteToBin(char *str REG("a0")) STK(hexByteToBin);
uint32_t getMouse(void);
void waitPressed(void);
void waitReleased(void);
uint8_t makePrintable(uint8_t c REG("d0")) STK(makePrintable);
char *binStringByte(uint8_t val REG("d0")) STK(binStringByte);
void copyMem(void *src REG("a0"), uint32_t count REG("d0"), void *dst REG("a1")) STK(copyMem);
int32_t toKB(int32_t val REG("d0")) STK(toKB);
int32_t random(int32_t d0 REG("d0"), int32_t d1 REG("d1"), int32_t d2 REG("d2"),
               int32_t d3 REG("d3"), int32_t d4 REG("d4"), int32_t d5 REG("d5"),
               int32_t d6 REG("d6"), int32_t d7 REG("d7")) STK(random);

// mainmenu.c
void mainMenu(void) __attribute__((noreturn));
void mainLoop(void) __attribute__((noreturn));

// Tail-jump to mainMenu without pushing a return address.
// Use instead of mainMenu() at the end of test handlers to prevent stack growth.
#define GOTO_MAINMENU() do { __asm volatile ("jmp _mainMenu"); __builtin_unreachable(); } while(0)
void initScreen(void);
void printMenu(void);
void filterON(void);
void filterOFF(void);
void swapMode(void);
void exitDiag(void);
