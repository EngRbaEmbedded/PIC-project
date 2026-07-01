/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Timer 0                                                             *
*Obs.:     Ligar a chave 2 do DIP DP2                                          *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

int conta_500, conta_1000, led_l, led_h;     //Variáveis de controle de tempo e para os leds

#INT_TIMER0                    //Identificação da interrupção do Timer 0
void trata_t0()                        //Função de tratamento da interrupção do Timer 0
{
conta_500++;                         /*Incrementa a variável conta_500. O programa entra aqui a cada  25ms*/
if (conta_500>=20)                 //Se conta_500 >= 20, ou seja, 20 x 25ms = 500ms
   {
    led_l = ~led_l;                      //Inverte o estado da variável led_l
    OUTPUT_BIT(PIN_D0,led_l);    //Coloca o valor de led_l no pino 0 da porta D
    conta_500 = 0;                    //Zera a variável conta_500
    conta_1000++;
    if (conta_1000>=2)
       {
       led_h = ~led_h; 
       conta_1000 = 0;
    OUTPUT_BIT(PIN_D1,led_h);
       } 
   }
SET_TIMER0(61);                  //Reinicia o valor do Timer 0
}
 

void main()                                        //Função principal
{
conta_500 = 0;                          //Inicializa a variável conta_500 com o valor 0
conta_1000 = 0;                     //Inicializa a variável conta_1000 com o valor 0
led_l = 0;                         //Inicializa a variável led_l com o valor 0
led_h = 0;                         //Inicializa a variável led_h com o valor 0
ENABLE_INTERRUPTS(GLOBAL);         //Habilita a interrupção global
ENABLE_INTERRUPTS(INT_TIMER0);  //Habilita a interrupção do Timer 0
SETUP_TIMER_0(RTCC_INTERNAL | RTCC_DIV_256 | RTCC_8_BIT);       /*Ajusta o Timer 0 para contagem
                                                                               através do clock interno e com
                                                                              prescaler de 1:256*/
SET_TIMER0(61);                               //Inicializa o Timer 0 com o valor 61

while(true)                                        //Loop principal
     {

     }
}

