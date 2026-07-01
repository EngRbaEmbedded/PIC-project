#include<16F877A.h>              //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT,BROWNOUT,NOLVP //Configuração dos fusíveis

void main()
{  

while (true)
         {
         output_D(0x00);	//Apaga todos os Led's da Porta D
         delay_ms(1000);	//Atraso de 1000ms (1 segundo)
	     output_D(0xFF);	//Acende Todos os Led's da Porta D
         delay_ms(1000);	//Atraso de 1000ms (1segundo)
         }	
}  
