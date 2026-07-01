#include<18F452.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#device ADC = 10                      //Define 10 bits para o resultado da conversão AD
#use delay (clock=8000000)        //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

#include "LCD_4B.c"

int16 ad;
int ciclo;

void main()
{

lcd_ini();         /*Chamada à função lcd_ini()... Esta função é para a inicialização
                do LCD e está no arquivo LCD8B.c*/ 
SETUP_ADC_PORTS(RA0_ANALOG);    //Configurada a entrada analógica, somente a entrada RA0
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
        printf(lcd_escreve,"%lu %c",ad,0x25); 
        delay_ms(300);
        }
} 
