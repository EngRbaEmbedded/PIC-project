///////////////////////////////////////////////////////////////////////////////
//                                                                           // 
//                    Placa de desenvolvimento ACE PIC 40                    // 
//                                                                           //
// Projeto:    Escrever mensagem no display                                  //
//             Escrita e leitura I2C                                         //
//                                                                           //
// Compilador: CCS C                                                         //
//                                                                           //
///////////////////////////////////////////////////////////////////////////////

#include <18F452.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)
#use rs232(baud=9600, xmit = PIN_C6, rcv = PIN_C7)

#include "LCD_8B.c"
#include "12Keys.c"

void main() {
  byte rd;
  
  //set_tris_b(0xF0);
  port_b_pullups(True);
  
  lcd_ini();
    
  printf("TESTE DE FUNCIONAMENTO DO TECLADO\n\r");
  printf("=============================\n\r");
  printf("\n\rPlaca de desenvolvimento ACEPIC 40\r\n");
  printf("\n\rMicrocontrolador PIC 16F877A;\r\n");
  printf("Baudrate = 9600 BPS;\r\n");
  printf("DataBits = 8.\r\n");
  printf("\r\n");
  printf("\r\nFaz a leitura da tecla digitada no teclado\r\n");
  printf("mostrando no Display e na serial.\r\n");
  
  printf(lcd_escreve,"\f   PIC16F877A");
  printf(lcd_escreve,"\n    Teclado.");
  
  delay_ms(1000);
  
  lcd_escreve("\f");
  printf(lcd_escreve,"Digite:\n");
  
  
  tecla_pres=0;
   
  while(TRUE) {
               tecla = trata_teclas();
               if (tecla_pres)
                              {
                              printf(Lcd_escreve,"%c", tecla);
                              printf("%c",tecla);
                              
                              }
               tecla_pres = 0;               
                                   
                                   
              }

}

