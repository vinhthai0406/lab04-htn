#include "printf.h"

module LightTempC {
    uses interface Boot;
    uses interface Timer<TMilli> as Timer0;
    uses interface Read<uint16_t> as LightRead;
    uses interface Read<uint16_t> as TempRead;
}
implementation {
    bool waitingForLight = FALSE;

    event void Boot.booted() {
        call Timer0.startPeriodic(2000);
    }

    event void Timer0.fired() {
        if (!waitingForLight) {
            waitingForLight = TRUE;
            call LightRead.read();
        }
    }

    event void LightRead.readDone(error_t error, uint16_t light) {
        if (error != SUCCESS) {
            waitingForLight = FALSE;
            return;
        }

        call TempRead.read();
        // Tạm giữ giá trị ánh sáng để in cùng nhiệt độ ở callback kế tiếp.
        lastLight = light;
    }

    event void TempRead.readDone(error_t error, uint16_t temp) {
        waitingForLight = FALSE;

        if (error != SUCCESS) {
            return;
        }

        printf("light_raw=%u temp_raw=%u\r\n", lastLight, temp);
        printfflush();
    }
}
