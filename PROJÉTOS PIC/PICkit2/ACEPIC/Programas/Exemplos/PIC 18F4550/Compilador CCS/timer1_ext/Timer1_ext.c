/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste interrupção Timer 1 - clock externo                           *
*Obs.:     Ligar a chave 2 do DIP DP2 e chave 6 do DIP DP3                     *
*          Pressionando 7 vezes o botão INT_TIMER1, os LEDs mudarão de estado  * 
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1  

#bit TIMER1IF = 0xF9E.0         //Define o bit 0 do resgistrador PIR1 como TIMER1IF

int leds=0;         //Declara e inicia variável leds


void main ()
{
OUTPUT_D(leds);       // Apaga todos os leds da porta D 

/* Configura o Timer 1 para contagem interna e prescaler de 1:8 */
SETUP_TIMER_1(T1_EXTERNAL|T1_DIV_BY_1);

/* Inicializa Timer 1 com o valor 3036 */   
SET_TIMER1(65530);



while(true)                  //Loop principal
        {
   if (TIMER1IF)             //Se o bit T0IF for igual a 1
              {
               TIMER1IF = 0;      //Faz o bit igual a 0
             SET_TIMER1(65530);   //Retoma o valor inicial do Timer 0
              OUTPUT_D(leds=~leds);      //Inverte a situação dos Leds
                           
              }
      delay_ms(300);            
        }
}
