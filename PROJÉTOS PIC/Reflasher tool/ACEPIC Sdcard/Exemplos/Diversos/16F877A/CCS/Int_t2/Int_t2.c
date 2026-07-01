#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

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