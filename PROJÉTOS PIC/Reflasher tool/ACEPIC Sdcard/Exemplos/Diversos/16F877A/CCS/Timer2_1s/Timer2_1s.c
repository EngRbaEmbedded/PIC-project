#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

#bit TIMER2IF = 0x0C.1   //Define o bit 1 do resgistrador PIR1 como TIMER2IF

int leds=0;			//Declara e inicia variável leds
int conta;			//Variável de controle para contagem do tempo

void main ()
{
OUTPUT_D(leds); 	// Apaga todos os leds da porta D 

/* Configura o Timer 0 para contagem interna e prescaler de 1:256 */
SETUP_TIMER_2(T2_DIV_BY_16,195,16);

/* Inicializa Timer 0 com o valor 61 */	
SET_TIMER2(0);

conta = 0;

while(true)							//Loop principal
        {
		if (TIMER2IF) 					//Se o bit T0IF for igual a 1
              {
               TIMER2IF = 0;					//Faz o bit igual a 0
		    SET_TIMER2(0);			//Retoma o valor inicial do Timer 0
		    conta++;					//Incrementa variável conta
		    if (conta >= 40)			//Se conta for >= 40
                  {
                   conta = 0;					//Zera variável conta
	             OUTPUT_D(leds=~leds);	//Inverte a situação dos Leds
                  } 
              } 		
        
        }
}
