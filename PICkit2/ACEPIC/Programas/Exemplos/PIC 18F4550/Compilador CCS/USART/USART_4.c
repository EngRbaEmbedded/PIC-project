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

char rec[4];               //Variável que receberá os caracteres vindos da serial
int i=0;

void trata_serial()
{
if ((rec[0]=='L') && (rec[1] == 'P') && (rec[2] == 'D'))
   OUTPUT_D(0xFF);


if ((rec[0]=='D') && (rec[1] == 'P') && (rec[2] == 'D'))
   OUTPUT_D(0x00);
}


void main()
{
while(true)
        {
        rec[i] = getc();         //Espera o caractere e quando deste, coloca na variável x   
        printf("%c",rec[i]);         //Retorna o caractere pela serial
        i++;
        if (rec[i-1] == 0x0d)
          {
           trata_serial();
           i=0;
          }  
        }
}

