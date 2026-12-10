#include "printf.h"
module ChaseLEDC {
        uses interface Boot;
        uses interface Timer<TMilli> as Timer0;
        uses interface Leds;
}
implementation {
        uint8_t current = 0;
        event void Boot.booted() {
                call Timer0.startPeriodic(500); // chu kỳ là 500ms
        }
        event void Timer0.fired() {
                // Tắt tất cả LED
                call Leds.set(0);
                // Bật LED tương ứng
                if (current == 0){
                        call Leds.led0On();
                        printf("LED 0 ON\r\n");
                }
                else if (current == 1){
                        call Leds.led1On();
                        printf("LED 1 ON\r\n");
                }
                else if (current == 2){
                        call Leds.led2On();
                        printf("LED 2 ON\r\n");
                }
                printfflush();
                current = (current + 1) % 3; // Lặp lại từ LED 0 đến 2
        }
}
