/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste Serial                                                        *
*Obs.:                                                                         *
********************************************************************************/
#include<18F4520.h> 
#use delay (clock=16000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP 
#use RS232 (Baud=19200, xmit = PIN_C6, rcv = PIN_C7)

void main()
{
while(true)
        {
         printf("A");
         delay_ms(1000);
        } 
}
