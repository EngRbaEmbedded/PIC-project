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

#include <16F877A.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)
#use rs232(baud=9600, xmit = PIN_C6, rcv = PIN_C7)

#include "LCD8B.c"
#include "12Keys.c"

int conta=0;

void main()
 {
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
   
  while(TRUE)
              {
               tecla = trata_teclas();
               if (tecla_pres)
                              {
                              if (conta>=16) 
                                                {
                                                 conta = 0;
                                                 lcd_pos_xy(1,2);
                                                 printf(lcd_escreve,"                ");
                                                 lcd_pos_xy(1,2); 
                                                }
                              printf(Lcd_escreve,"%c", tecla);
                              printf("%c",tecla); 
                              conta++;                             
                              }
               tecla_pres = 0;           
             }
}

