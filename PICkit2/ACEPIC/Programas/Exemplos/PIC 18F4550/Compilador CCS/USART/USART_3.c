/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste Serial                                                        *
*Obs.:                                                                         *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 
#use RS232 (Baud=4800, xmit = PIN_C6, rcv = PIN_C7)

void main()
{
while(true)
        {
         printf("ACEPIC\r\n");      //Retorna o caractere pela serial
         delay_ms(1000);
         printf("Tecnologia e Treinamento\r\n");      //Retorna o caractere pela serial
         delay_ms(1000);
        }
}
