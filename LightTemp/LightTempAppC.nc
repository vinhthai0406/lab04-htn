#define NEW_PRINTF_SEMANTICS
#include "printf.h"

configuration LightTempAppC {
}
implementation {
    components MainC, LightTempC as App;
    components new TimerMilliC() as Timer0;
    components new HamamatsuS1087ParC() as Photo;
    components SensirionSht11C;
    components PrintfC;
    components SerialStartC;

    App.Boot -> MainC.Boot;
    App.Timer0 -> Timer0;
    App.LightRead -> Photo;
    App.TempRead -> SensirionSht11C.Temperature;
}
