#include <18F4550.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)

#include "LCD_4B.c"

void main() {

  lcd_ini();
  
  delay_ms(500);
  
  printf(lcd_escreve,"\f   PIC18F4550");
  printf(lcd_escreve,"\nTEST LCD DISPLAY");

  while(true) {
               delay_ms(2000);
               printf(lcd_escreve,"\f"); //Limpa Display
               printf(lcd_escreve,"Test LCD Display");
               printf(lcd_escreve,"\n   PIC18F4550   ");
               delay_ms(2000);
               printf(lcd_escreve,"\f   PIC18F4550");
               printf(lcd_escreve,"\nTEST LCD DISPLAY");
              }

}

