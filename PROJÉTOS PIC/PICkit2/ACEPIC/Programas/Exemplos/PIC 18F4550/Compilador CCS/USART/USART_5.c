/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste Serial                                                        *
*Obs.:     Ligar chave 1 do DIP DP1                                            *
********************************************************************************/
#include<18F4550.h> 
#device ADC = 10
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 
#use RS232 (Baud=4800, xmit = PIN_C6, rcv = PIN_C7)

char rec[4];            //Variável que receberá os caracteres vindos da serial
int i=0;               //Variável de controle para contagem dos caracteres
int16 ad;

void trata_serial()
{
if ((rec[0]=='A') && (rec[1] == 'D') && (rec[2] == 'C'))
   {
    OUTPUT_BIT(PIN_D0,1);
    delay_ms(100);   
    ad =    READ_ADC();
    OUTPUT_BIT(PIN_D0,0);
    printf("ADC = %lu\r\n",ad);
   }   

}


void main()
{
SETUP_ADC_PORTS(AN0);       //Configurada a entrada analógica, somente a entrada RA0
SETUP_ADC(ADC_CLOCK_INTERNAL);    //Configurado o conversor AD interno   
SET_ADC_CHANNEL(0);            //Configurado o canal de leitura 0   

while(true)
        {
            rec[i] = getc();         /*Espera o caractere e quando deste, coloca na matriz rec na 
                   posição i*/   
            printf("%c",rec[i]);      //Retorna o caractere pela serial
            i++;            //Incrementa a variável de controle
            if (rec[i-1] == 0x0d)      //Verifica 1 posição na matriz anterior à variável i
               {            //Se o caractere recebido for equivalente ao ‘enter’
                printf("\r\n");
                trata_serial();      //chama a função trata_serial()
                i=0;            //zera a variável i
               }  
        }
}
