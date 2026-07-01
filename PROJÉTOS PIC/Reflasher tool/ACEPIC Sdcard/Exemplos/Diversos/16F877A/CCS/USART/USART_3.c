#include<16F877A.h>               //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	 //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis
#use RS232 (Baud=4800, xmit = PIN_C6, rcv = PIN_C7)

void main()
{
while(true)
        {
         printf("ACEPIC\r\n");		//Retorna o caractere pela serial
         delay_ms(1000);
         printf("Tecnologia e Treinamento\r\n");		//Retorna o caractere pela serial
         delay_ms(1000);
        }
}
