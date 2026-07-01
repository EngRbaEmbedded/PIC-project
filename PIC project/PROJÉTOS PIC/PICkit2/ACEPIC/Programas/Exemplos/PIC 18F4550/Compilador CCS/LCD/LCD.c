/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste LCD                                                           *
*Obs.:     Ligar chave 1 do DIP DP2 para acender o Backlight                   * 
********************************************************************************/
#include <18F4550.h>
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 
#use delay(clock=8000000)


#include "LCD8B.c"

void main() {

  lcd_ini();
  
  delay_ms(200);
  
  printf(lcd_escreve,"\f   PIC18F4550   ");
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


