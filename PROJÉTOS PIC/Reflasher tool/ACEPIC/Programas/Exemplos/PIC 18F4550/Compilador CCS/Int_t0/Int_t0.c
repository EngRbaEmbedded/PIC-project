/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste interrupção Timer 0 - clock interno                           *
*Obs.:     Ligar a chave 2 do DIP DP2                                          *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

int conta, leds;

#INT_TIMER0
void trata_t0()
{
conta++;
if (conta>=40)
   {
    leds = ~leds;
    OUTPUT_D(leds);
    conta = 0;
   }
SET_TIMER0(61); 
}

void main()
{
conta=0;
leds = 0;

ENABLE_INTERRUPTS(GLOBAL | INT_TIMER0);
SETUP_TIMER_0(RTCC_INTERNAL | RTCC_DIV_256 | RTCC_8_BIT);
SET_TIMER0(61);


while(true)
     {
     }
} 
