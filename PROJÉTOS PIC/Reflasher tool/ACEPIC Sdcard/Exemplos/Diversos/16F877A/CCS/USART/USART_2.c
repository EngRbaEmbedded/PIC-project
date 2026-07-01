#include<16F877A.h>               //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	 //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis
#use RS232 (Baud=4800, xmit = PIN_C6, rcv = PIN_C7)

char x;

void main()
{
while(true)
        {
         x = getc();
         printf("%c",x);
         if (x=='a') OUTPUT_D(0xFF);
         if (x=='b') OUTPUT_D(0x00);
         
        } 
}
