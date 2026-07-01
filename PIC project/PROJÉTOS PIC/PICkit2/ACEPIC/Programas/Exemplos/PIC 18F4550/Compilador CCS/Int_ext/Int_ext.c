/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste da interrupção externa no pino RB0                            *
*Obs.:     Ligar a chave 2 do DIP DP2                                      *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

int leds;

#INT_EXT
void trata_ext()
{
leds = ~leds;
OUTPUT_D(leds);
}

void main()
{
leds = 0x00;

EXT_INT_EDGE(H_TO_L);
ENABLE_INTERRUPTS(GLOBAL | INT_EXT);


while(true)
     {
     }
} 
