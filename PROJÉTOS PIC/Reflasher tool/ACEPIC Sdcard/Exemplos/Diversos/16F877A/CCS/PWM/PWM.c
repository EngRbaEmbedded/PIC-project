#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

unsigned int ciclo=0;

void main()
{
setup_timer_2(T2_DIV_BY_1, 250, 1);
setup_ccp1(CCP_PWM);

while(true)
        {
        set_pwm1_duty(ciclo);
        ciclo++;
        delay_ms(100);
        }
} 


