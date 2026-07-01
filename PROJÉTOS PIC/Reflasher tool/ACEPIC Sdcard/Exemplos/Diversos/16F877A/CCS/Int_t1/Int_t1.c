#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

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
SETUP_TIMER_0(RTCC_INTERNAL | RTCC_DIV_256);
SETUP_TIMER_1(T1_INTERNAL|T1_DIV_BY_8);
SET_TIMER0(61);
SET_TIMER1(3036);


while(true)
     {
     }
} 