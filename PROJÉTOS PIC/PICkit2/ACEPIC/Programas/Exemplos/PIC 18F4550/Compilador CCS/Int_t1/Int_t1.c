/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste interrupção Timer 0 e Timer 2 - clock interno                 *
*Obs.:     Ligar a chave 2 do DIP DP2                                          *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

int conta_500, conta_1000, led_l, led_h;

#INT_TIMER0
void trata_t0()
{
conta_500++;
if (conta_500>=20)
   {
    led_l = ~led_l;
    led_l = led_l | led_h;
    OUTPUT_D(led_l);
    conta_500 = 0;
   }
SET_TIMER0(61); 
}

#INT_TIMER1
void trata_t1()
{
conta_1000++;
if (conta_1000>=4)
   {
    led_h = ~led_h;
    led_h = led_h & 0b11110000;
    OUTPUT_D(led_h);
    conta_1000 = 0;
   }
SET_TIMER1(3036); 
}

void main()
{
conta_500 = 0;
conta_1000 = 0;
led_l = 0b11110000;
led_h = 0b00000000;

ENABLE_INTERRUPTS(GLOBAL);
ENABLE_INTERRUPTS(INT_TIMER0);
ENABLE_INTERRUPTS(INT_TIMER1);
SETUP_TIMER_0(RTCC_INTERNAL | RTCC_DIV_256 |RTCC_8_BIT);
SETUP_TIMER_1(T1_INTERNAL|T1_DIV_BY_8);
SET_TIMER0(61);
SET_TIMER1(3036);


while(true)
     {
     }
} 
