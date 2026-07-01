#include<16F877A.h>              //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT,BROWNOUT,NOLVP //Configuração dos fusíveis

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
