#include <18F4520.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)

boolean led1, led2, led3, led4;

void main() {
 
  output_b(0x00);
  led1 = 0;
  led2 = 0;
  led3 = 0;
  led4 = 0;

  while(TRUE) {
               if (!input(PIN_A2))
                  {
                  led1= ~led1;
                  OUTPUT_BIT(PIN_B2,led1);
                  delay_ms(500);
                  }
               if (!input(PIN_A4))
                  {
                  led2= ~led2;
                  OUTPUT_BIT(PIN_B3,led2);
                  delay_ms(500);
                  }
               if (!input(PIN_C0))
                  {
                  led3= ~led3;
                  OUTPUT_BIT(PIN_B4,led3);
                  delay_ms(500);
                  }
               if (!input(PIN_C1))
                  {
                  led4= ~led4;
                  OUTPUT_BIT(PIN_B5,led4);
                  delay_ms(500);
                  }   
                              
              }

}

