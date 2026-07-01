#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

void main()
{
PORT_B_PULLUPS(true);		//Habilita resistores de Pull-Up
SET_TRIS_B(0X0F);			/*Configura os 4 bits menos significativos como entrada
							... e os 4 bits mais significativos como saída para a porta B*/

OUTPUT_B(0X00);			//Limpa Porta B			


while (true)					//Loop principal
      {
	if (!input(PIN_B0)) OUTPUT_HIGH(PIN_D0); 	/*Se botão pino B0 pressionado
												...acende led no pino D0*/
	if (!input(PIN_B1)) OUTPUT_HIGH(PIN_D1);	/*Se botão pino B1 pressionado
												...acende led no pino D1*/
	if (!input(PIN_B2)) OUTPUT_HIGH(PIN_D2);	/*Se botão pino B2 pressionado
												...acende led no pino D2*/
	if (!input(PIN_B3)) OUTPUT_HIGH(PIN_D3);	/*Se botão pino B3 pressionado
												...acende led no pino D3*/
      }	
}  
