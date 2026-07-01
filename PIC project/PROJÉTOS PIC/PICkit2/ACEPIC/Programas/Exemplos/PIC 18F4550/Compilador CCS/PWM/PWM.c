/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste PWM                                                           *
*Obs.:     Ligar chave 7 do DIP DP1 para Ventilador                            *
*          Ligar chave 8 do DIP DP1 para Buzzer                                *
*          Ligar chave 8 do DIP DP2 para LED PWM1                              *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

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


