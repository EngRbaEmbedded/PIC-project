#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

#bit TIMER1IF = 0x0C.0   		//Define o bit 0 do resgistrador PIR1 como TIMER1IF

int leds=0;			//Declara e inicia variável leds
int conta;			//Variável de controle para contagem do tempo

void main ()
{
OUTPUT_D(leds); 		// Apaga todos os leds da porta D 

/* Configura o Timer 1 para contagem interna e prescaler de 1:8 */
SETUP_TIMER_1(T1_INTERNAL|T1_DIV_BY_8);

/* Inicializa Timer 1 com o valor 3036 */	
SET_TIMER1(3036);

conta = 0;

while(true)						//Loop principal
        {
	if (TIMER1IF) 				//Se o bit T0IF for igual a 1
              {
               TIMER1IF = 0;		//Faz o bit igual a 0
	          SET_TIMER1(3036);	//Retoma o valor inicial do Timer 0
	    	    conta++;				//Incrementa variável conta
	          if (conta >= 4)		//Se conta for >= 40
                  {
                   conta = 0;					//Zera variável conta
                  OUTPUT_D(leds=~leds);		//Inverte a situação dos Leds
                  } 
              } 	        
        }
}
