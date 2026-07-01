///////////////////////////////////////////////////////////////////////////////
//                                                                           // 
//                    Placa de desenvolvimento ACE PIC 40                    // 
//                                                                           //
// Projeto:    Escrever mensagem nas duas linhas do display configurado      //
//             p/ 8bits                                                      //
//                                                                           //
// Compilador: CCS C                                                         //
//                                                                           //
///////////////////////////////////////////////////////////////////////////////
#include <16F877A.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)

#include "LCD8B.c"

void main() {

  lcd_ini();
  
  delay_ms(500);
  
  printf(lcd_escreve,"   PIC16F877A   ");
  printf(lcd_escreve,"\nTEST LCD DISPLAY");

  while(true) {
               delay_ms(2000);
               printf(lcd_escreve,"\f"); //Limpa Display
               printf(lcd_escreve,"Test LCD Display");
               printf(lcd_escreve,"\n   PIC16F877A   ");
               delay_ms(2000);
               printf(lcd_escreve,"\f   PIC16F877A");
               printf(lcd_escreve,"\nTEST LCD DISPLAY");
              }

}

