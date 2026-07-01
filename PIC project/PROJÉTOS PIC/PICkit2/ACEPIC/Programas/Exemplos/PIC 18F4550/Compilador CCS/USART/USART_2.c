/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste Serial                                                        *
*Obs.:     Ligar chave 2 do DIP DP2                                            *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 
#use RS232 (Baud=4800, xmit = PIN_C6, rcv = PIN_C7)

char x;

void main()
{
while(true)
        {
         x = getc();
         printf("%c",x);
         if (x=='a') OUTPUT_D(0xFF);
         if (x=='b') OUTPUT_D(0x00);
         
        } 
}
