/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Acionamento dos Led's conectados à porta D                          *
*Obs.:     Ligar chave 2 do DIP DP2                                            * 
********************************************************************************/

#include <18F4520.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)

#include "B_18F4520.h"

void main() {

TRISD = 0x00;
PORTD = 0X00;

while (true) {
   PORTD.RD0 = 1;
   delay_ms(1000);
   PORTD.RD0 = 0;
   delay_ms(1000);
   } 
}
