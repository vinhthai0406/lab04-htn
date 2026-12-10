module LightLEDC {
    uses interface Boot;
    uses interface Timer<TMilli> as Timer;
    uses interface Leds;
    uses interface Read<uint16_t> as Light;
}
implementation {
    // Ngưỡng ví dụ theo số đo ADC thô, KHÔNG phải lux.
    // Cần đo thử và điều chỉnh theo mote/môi trường.
    const uint16_t LOW_LIMIT = 100;
    const uint16_t HIGH_LIMIT = 1000;

    bool reading = FALSE;

    event void Boot.booted() {
        call Timer.startPeriodic(1000);
    }

    event void Timer.fired() {
        if (!reading) {
            reading = TRUE;
            call Light.read();
        }
    }

    event void Light.readDone(error_t error, uint16_t value) {
        reading = FALSE;

        if (error != SUCCESS) {
            call Leds.set(0);
            return;
        }

        call Leds.set(0);

        if (value > HIGH_LIMIT) {
            call Leds.led0On();       // LED đỏ
        } else if (value >= LOW_LIMIT) {
            call Leds.led2On();       // LED vàng
        } else {
            call Leds.led1On();       // LED xanh lá, thay cho xanh dương
        }
    }
}
