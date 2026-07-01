/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste PWM                                                           *
*Obs.:     Ligar chave 1 do DIP DP1                                            *
*          Ligar chave 7 do DIP DP1 para Ventilador                            *
*          Ligar chave 8 do DIP DP1 para Buzzer                                *
*          Ligar chave 8 do DIP DP2 para LED PWM1                              *
********************************************************************************/
#include<18F4550.h> 
#device ADC = 10
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

#include "LCD8B.c"

int16 ad;
int ciclo;

void main()
{

lcd_ini();         /*Chamada à função lcd_ini()... Esta função é para a inicialização
                do LCD e está no arquivo LCD8B.c*/ 
SETUP_ADC_PORTS(AN0);    //Configurada a entrada analógica, somente a entrada RA0
SETUP_ADC(ADC_CLOCK_INTERNAL); //Configurado o conversor AD interno   
SET_ADC_CHANNEL(0);            //Configura leitura do canal analógico 0

setup_timer_2(T2_DIV_BY_1, 250, 1);
setup_ccp1(CCP_PWM);

printf(lcd_escreve,"\fDuty = ");      //Escreve na primeira linha a palavra ACEPIC

while(true)
        {
        ad = READ_ADC();
        
        set_pwm1_duty(ad);
        ad = ((ad /4) * 100) / 255;
        lcd_pos_xy(8,1);
        printf(lcd_escreve,"    " ); 
        lcd_pos_xy(8,1);
        printf(lcd_escreve,"%lu",ad); 
        delay_ms(500);
        }
} 
