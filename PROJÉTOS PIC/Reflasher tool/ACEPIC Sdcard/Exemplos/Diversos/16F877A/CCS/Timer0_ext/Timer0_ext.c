#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

#bit T0IF = 0x0b.2   		//Define o bit 2 do resgistrador INTCON como T0IF

int leds=0;			//Declara e inicia variável leds

void main ()
{
OUTPUT_D(leds); 		// Apaga todos os leds da porta D 

/* Configura o Timer 0 para contagem interna e prescaler de 1:256 */
SETUP_TIMER_0(RTCC_EXT_H_TO_L | RTCC_DIV_2);

/* Inicializa Timer 0 com o valor 61 */	
SET_TIMER0(250);

while(true)					//Loop principal
        {
	if (T0IF) 				//Se o bit T0IF for igual a 1
              {
               T0IF = 0;				//Faz o bit igual a 0
	          SET_TIMER0(250);			//Retoma o valor inicial do Timer 0
	          OUTPUT_D(leds=~leds);		//Inverte a situação dos Leds
               } 
      delay_ms(500);	        
        }
}
