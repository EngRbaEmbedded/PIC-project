#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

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
SETUP_TIMER_0(RTCC_INTERNAL | RTCC_DIV_256);
SET_TIMER0(61);


while(true)
     {
     }
} 