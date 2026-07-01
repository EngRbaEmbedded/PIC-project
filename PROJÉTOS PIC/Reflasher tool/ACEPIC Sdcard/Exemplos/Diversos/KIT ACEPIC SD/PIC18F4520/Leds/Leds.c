#include <18F4520.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)

void main() {

  int i, led;

  led = 2;
  output_b(0x00);

  while(TRUE) {
               for (i=0;i<=4;i++) {
                                   output_b(0x00);
                                   delay_ms(100);
                                   output_b(0xFC);
                                   delay_ms(100);
                                  }
               output_b(0x00);
               for (i=2;i<=8;i++) {
                                   delay_ms(100);
                                   output_b(led);
                                   rotate_left(&led,1);
                                  }
               rotate_right(&led,1);                   
               for (i=2;i<=8;i++) {
                                   delay_ms(100);
                                   output_b(led);
                                   rotate_right(&led,1);
                                  } 
               led = 2;                   
               delay_ms(100);                   
                              
              }

}

