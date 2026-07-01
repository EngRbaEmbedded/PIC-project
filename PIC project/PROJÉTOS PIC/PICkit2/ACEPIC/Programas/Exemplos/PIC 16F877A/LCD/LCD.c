/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste LCD                                                           *
*Obs.:     Ligar chave 1 do DIP DP2 para acender o Backlight                   * 
********************************************************************************/
#include<16F877A.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)


#include "LCD8B.c"

void main() {

  lcd_ini();
  
  delay_ms(200);
  
  printf(lcd_escreve,"\f   PIC16F877A   ");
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


