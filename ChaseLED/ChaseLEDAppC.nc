#define NEW_PRINTF_SEMANTICS
#include "printf.h"
configuration ChaseLEDAppC {
}
implementation {
    components MainC, ChaseLEDC as App;
    components new TimerMilliC() as Timer0;
    components LedsC;
    components PrintfC;
    components SerialStartC;

    App -> MainC.Boot;
    App.Timer0 -> Timer0;
    App.Leds -> LedsC;
}
