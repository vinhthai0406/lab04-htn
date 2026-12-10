configuration LightLEDAppC {
}
implementation {
    components MainC, LightLEDC as App;
    components new TimerMilliC() as Timer;
    components LedsC;
    components new HamamatsuS1087ParC() as Photo;

    App.Boot -> MainC.Boot;
    App.Timer -> Timer;
    App.Leds -> LedsC;
    App.Light -> Photo;
}
