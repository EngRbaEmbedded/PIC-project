///////////////////////////////////////////////////////////////////////////////
//                                                                           // 
//                    Placa de desenvolvimento ACE PIC 40                    // 
//                                                                           //
// Projeto:    Fazer com que os Led's ligados à porta D pisquem a cada 1 s   //
// Obs.:       Fechar o Jumper LED/HAB e retirar o LCD                       //
// Compilador: CCS C                                                         //
//                                                                           //
///////////////////////////////////////////////////////////////////////////////


#include <18F452.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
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
