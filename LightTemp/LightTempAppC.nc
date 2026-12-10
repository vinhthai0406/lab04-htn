#define NEW_PRINTF_SEMANTICS
#include "printf.h"

configuration LightTempAppC {
}
implementation {
    components MainC, LightTempC as App;
    components new TimerMilliC() as Timer0;
    components new HamamatsuS1087ParC() as Photo;
    components new SensirionSht11C() as Sht11;
    components PrintfC;
    components SerialStartC;

    App.Boot -> MainC.Boot;
    App.Timer0 -> Timer0;
    App.LightRead -> Photo;
    App.TempRead -> Sht11.Temperature;
}
