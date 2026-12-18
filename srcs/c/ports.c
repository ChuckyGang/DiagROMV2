#include "globalvars.h"
#include "generic.h"

// Porttests menu, 4 - Joystick/Mouse ports (New C Version).
// Called from JoyTestC in porttest.s, which saves and restores all registers
// around the call and then goes back to the Porttests menu.
void joyTestC(VARS)
{
       initScreen();
       print("\002Joystick/Mouse ports\n\n",CYAN);
       print("Press any key or button to exit",GREEN);

       ClearBuffer();
       do
       {
              getInput();
       } while(!globals->BUTTON);
       ClearBuffer();
}
