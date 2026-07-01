/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste de escrita na memória EEPROM interna                          *
*Obs.:                                                                         *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 
#include "LCD8B.c"

int x;

void main()
{  

lcd_ini();

printf(lcd_escreve,"\f  TESTE EEPROM");
printf(lcd_escreve,"\nEscrita 0X10: ");

write_eeprom(0x10,'A');

delay_ms(2000);

lcd_pos_xy(15,2);

printf(lcd_escreve,"OK");

delay_ms(100);

while (true)
         {
         if (!input(PIN_B0))
            {
             x = read_eeprom(0x10);
             printf(lcd_escreve,"\nLeitura 0X10: %c ",x);
            }
         }   
}  
