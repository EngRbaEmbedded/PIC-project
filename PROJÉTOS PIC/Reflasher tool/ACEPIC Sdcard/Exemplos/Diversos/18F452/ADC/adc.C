///////////////////////////////////////////////////////////////////////////////
//                                                                           // 
//                    Placa de desenvolvimento ACE PIC 40                    // 
//                                                                           //
// Projeto:    Escrever mensagem na porta serial de um PC;                   //
//             Escrever mensagem no Display.                                 //
//             Mostrar conversão Analógico-Digital.                          //
//                                                                           //
// Compilador: CCS C                                                         //
//                                                                           //
///////////////////////////////////////////////////////////////////////////////

#include <18F452.h>
#device ADC=10
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)
#use rs232(baud = 9600, xmit = PIN_C6, rcv = PIN_C7)

#include "LCD_8B.c"

void main() {
  long valor;
  int conta=0;

  //set_tris_b(0x00);
  //Output_B(0x00);
  
  setup_port_a( AN0 );
  setup_adc( ADC_CLOCK_INTERNAL );
  set_adc_channel( 0 );
  
  lcd_ini();
  
  printf("TESTE DE FUNCIONAMENTO DA PORTA SERIAL - RS232 E CONVERSOR AD\n\r");
  printf("=============================================================\n\r");
  printf("\n\rPlaca de desenvolvimento ACE PIC 40\r\n");
  printf("\n\rMicrocontrolador PIC 16F877A;\r\n");
  printf("Baudrate = 9600 BPS;\r\n");
  printf("DataBits = 8;\r\n");
  printf("Conversor AD = 10 bits.\r\n");
  printf("\r\n");
  
  delay_ms(1000);
   
  printf(lcd_escreve,"\f   Leitura AD   ");
  printf(lcd_escreve,"\nValor = ");
  
  while(TRUE) {
               valor = read_adc();
               printf("%4lu ",valor);
               lcd_pos_xy(9,2);
               printf(lcd_escreve,"%4lu    ",valor);
               delay_ms(500);
               conta++;
               if (conta>=10) {
                               printf("\r\n");
                               conta=0;
                              }
               }

}
