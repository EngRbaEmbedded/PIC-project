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


#include "LCD_8B.c"

void main() {
  long adc1, adc2;  

   
  Setup_adc_ports(RA0_RA1_RA3_ANALOG);
  setup_adc( ADC_CLOCK_INTERNAL );
    
  lcd_ini();
    
  delay_ms(500);
   
  printf(lcd_escreve,"\f   Leitura AD   ");
  
  delay_ms(1000);
  
  printf(lcd_escreve,"\f");
  
      
  while(TRUE) {
               set_adc_channel(0);
               delay_us(15);
               adc1 = read_adc();
               lcd_pos_xy(1,1);
               printf(lcd_escreve,"ADC1 = %4lu",adc1);
               delay_ms(100);
               set_adc_channel(1);
               delay_us(15);
               adc2 = read_adc();
               printf(lcd_escreve,"\nADC2 = %4lu",adc2);
               delay_ms(100);
               
               }

}
