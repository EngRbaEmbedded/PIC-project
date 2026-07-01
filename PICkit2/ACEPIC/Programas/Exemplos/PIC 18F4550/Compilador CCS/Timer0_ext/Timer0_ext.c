/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste interrupção Timer 0 - clock externo                           *
*Obs.:     Ligar a chave 2 do DIP DP2 e chave 5 do DIP DP3                     *
*          pressionando 12 vezes o botão INT_TMR0 os LEDs mudarão de estado    *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

#bit T0IF = 0xFF2.2         //Define o bit 2 do resgistrador INTCON como T0IF

int leds=0;         //Declara e inicia variável leds

void main ()
{
OUTPUT_D(0xFF);       // Apaga todos os leds da porta D 

delay_ms(500);

OUTPUT_D(0x00);

/* Configura o Timer 0 para contagem interna e prescaler de 1:256 */
SETUP_TIMER_0(RTCC_EXT_L_TO_H | RTCC_DIV_2 |RTCC_8_BIT);

/* Inicializa Timer 0 com o valor 61 */   
SET_TIMER0(250);

while(true)               //Loop principal
        {
   if (T0IF)             //Se o bit T0IF for igual a 1
              {
               T0IF = 0;            //Faz o bit igual a 0
               SET_TIMER0(250);         //Retoma o valor inicial do Timer 0
               OUTPUT_D(leds=~leds);      //Inverte a situação dos Leds
               } 
      delay_ms(500);           
        }
}
