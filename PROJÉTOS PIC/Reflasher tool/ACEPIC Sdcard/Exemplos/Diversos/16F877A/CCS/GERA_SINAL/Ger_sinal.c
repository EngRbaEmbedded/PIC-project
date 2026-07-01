#include<16F877A.h>           //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#use delay (clock=8000000)    //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis

#include "LCD8B.c"

int chg=0;
int conta = 0;
unsigned int vlr=20;

#INT_TIMER0
void trata_t0()
{
conta++;
if (conta>=vlr)
   {
    chg = ~chg;
    OUTPUT_BIT(PIN_A4,chg);
    OUTPUT_BIT(PIN_C1,chg);
    conta = 0;
   }
SET_TIMER0(61); 
}

void main()
{
PORT_B_PULLUPS(true); //Habilita resistores de Pull-Up
SET_TRIS_B(0X0F);     /*Configura os 4 bits menos significativos como entrada
                      ... e os 4 bits mais significativos como saída para a porta B*/

OUTPUT_B(0X00);       //Limpa Porta B 

vlr = 20;

//ENABLE_INTERRUPTS(GLOBAL | INT_TIMER0);
SETUP_TIMER_0(RTCC_INTERNAL | RTCC_DIV_256);
SET_TIMER0(61);

LCD_ini();

printf(lcd_escreve,"     ACEPIC");
printf(lcd_escreve,"\nTempo = 1s");

while(true)
   {
    if (!input(PIN_B0)) {
                         lcd_pos_xy(9,2);
                         printf(lcd_escreve,"5s      ");
                         vlr = 100;
                         DISABLE_INTERRUPTS(GLOBAL | INT_TIMER0);
                        }
    if (!input(PIN_B1)) {
                         lcd_pos_xy(9,2);
                         printf(lcd_escreve,"1s      ");
                         vlr = 20;
                         DISABLE_INTERRUPTS(GLOBAL | INT_TIMER0);
                        }
    if (!input(PIN_B2)) {
                         lcd_pos_xy(9,2);
                         printf(lcd_escreve,"500ms   ");
                         vlr = 10;
                         DISABLE_INTERRUPTS(GLOBAL | INT_TIMER0);
                        }
    if (!input(PIN_B3)) {
                         lcd_pos_xy(15,2);
                         printf(lcd_escreve,"OK");
                         ENABLE_INTERRUPTS(GLOBAL | INT_TIMER0);
                        }
    delay_ms(150);                    
   }
}
