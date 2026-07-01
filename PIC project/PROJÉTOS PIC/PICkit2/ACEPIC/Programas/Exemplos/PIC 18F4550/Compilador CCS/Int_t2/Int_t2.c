/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste interrupção Timer 2                                           *
*Obs.:     Ligar a chave 2 do DIP DP2                                          *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

int conta, leds;

#INT_TIMER2
void trata_t2()
{
conta++;
if (conta>=40)
   {
    leds = ~leds;
    OUTPUT_D(leds);
    conta = 0;
   }
SET_TIMER2(55); 
}

void main()
{
conta=0;
leds = 0;

ENABLE_INTERRUPTS(GLOBAL);
ENABLE_INTERRUPTS(INT_TIMER2);
/* Configura o Timer 2 com prescaler e postcaler de 1:16 e registrador PR2 com 255 */
SETUP_TIMER_2(T2_DIV_BY_16,255,16);

/* Inicializa Timer 2 com o valor 55 */   
SET_TIMER2(55);



while(true)
     {
     }
} 
