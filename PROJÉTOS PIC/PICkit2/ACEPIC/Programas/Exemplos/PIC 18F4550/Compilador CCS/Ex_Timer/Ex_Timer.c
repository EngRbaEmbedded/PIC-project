/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Timer 0 e Timer 1                                                   *
*Obs.:     Ligar a chave 2 do DIP DP2                                          *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 


int conta_500, conta_1000, led_l, led_h;     //Variáveis de controle de tempo e para os leds

#INT_TIMER0                    //Identificação da interrupção do Timer 0
void trata_t0()                        //Função de tratamento da interrupção do Timer 0
{
conta_500++;                         /*Incrementa a variável conta_500. O programa entra aqui a cada 
                                            25ms*/
if (conta_500>=20)                 //Se conta_500 >= 20, ou seja, 20 x 25ms = 500ms
   {
    led_l = ~led_l;                      //Inverte o estado da variável led_l
    OUTPUT_BIT(PIN_D0,led_l);    //Coloca o valor de led_l no pino 0 da porta D
    conta_500 = 0;                    //Zera a variável conta_500
   }
SET_TIMER0(61);                  //Reinicia o valor do Timer 0
}
 

#INT_TIMER1                      //Identificação da interrupção do Timer 1
void trata_t1()                          //Função de tratamento da interrupção do Timer 1
{
conta_1000++;                        /*Incrementa a variável conta_1000. O programa entra aqui a
                                                  cada 250ms*/
if (conta_1000>=4)                 //Se conta_1000 >= 4, ou seja, 4 x 250ms = 1000ms ou 1 segundo
   {
    led_h = ~led_h;                 //Inverte o estado da variável led_h    

    OUTPUT_BIT(PIN_D6,led_h);   //Coloca o valor de led_h no pino 6 da porta D
    OUTPUT_BIT(PIN_D7,led_h);   //Coloca o valor de led_h no pino 6 da porta D
    conta_1000 = 0;                  //Zera a variável conta_1000
   }
SET_TIMER1(3036);                        //Reinicia o valor do Timer 1
} 

void main()                                        //Função principal
{
conta_500 = 0;                          //Inicializa a variável conta_500 com o valor 0
conta_1000 = 0;                     //Inicializa a variável conta_1000 com o valor 0
led_l = 0;                         //Inicializa a variável led_l com o valor 0
led_h = 0;                         //Inicializa a variável led_h com o valor 0
ENABLE_INTERRUPTS(GLOBAL);                                          //Habilita a interrupção global
ENABLE_INTERRUPTS(INT_TIMER0);                                               //Habilita a interrupção do Timer 0
ENABLE_INTERRUPTS(INT_TIMER1);                                               //Habilita a interrupção do Timer 1
SETUP_TIMER_0(RTCC_INTERNAL | RTCC_DIV_256 | RTCC_8_BIT);        /*Ajusta o Timer 0 para contagem
                                                                                através do clock interno e com
                                                                               prescaler de 1:256*/
SETUP_TIMER_1(T1_INTERNAL|T1_DIV_BY_8);                  /*Ajusta o Timer 1 para contagem
                                                                               através do clock interno e com 
                                                                               prescaler de 1:8*/
SET_TIMER0(61);                               //Inicializa o Timer 0 com o valor 61
SET_TIMER1(3036);                           //inicializa o Timer 1 com  o valor 3036

while(true)                                        //Loop principal
     {

     }
}

