/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Acionamento dos Led's conectados à porta D                          *
*Obs.:     Ligar chave 2 do DIP DP2                                            * 
********************************************************************************/

#include <18F4550.h>
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 
#use delay(clock=8000000)

void main() {

  int i, led;

  led = 1;
  set_tris_d(0x00);
  output_d(0x00);

  while(TRUE) {
               for (i=0;i<=4;i++) {
                                   output_d(0x00);
                                   delay_ms(100);
                                   output_d(0xFF);
                                   delay_ms(100);
                                  }
               output_d(0x00);
               for (i=0;i<=7;i++) {
                                   delay_ms(100);
                                   output_d(led);
                                   rotate_left(&led,1);
                                  }
               rotate_right(&led,1);                   
               for (i=0;i<=7;i++) {
                                   delay_ms(100);
                                   output_d(led);
                                   rotate_right(&led,1);
                                  } 
               led = 1;                   
               delay_ms(100);                   
                              
              }

}
