#include<18F452.h>    //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#device ADC = 10       //Define 10 bits para o resultado da conversão AD 
#use delay (clock=8000000)  //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis
 
#include "LCD_4B.c"     //Diretiva de inclusão do arquivo LCD8B.c ao projeto

long int ad0;           //Variáves para armazenamento da conversão


void main()           //Função principal 
{                                  
lcd_ini();          //Chama a função para inicialização do LCD     

Output_Low(PIN_A5);  //desliga rele

SETUP_ADC_PORTS(RA0_RA1_RA3_ANALOG); //Configura as entradas analógicas RA0,RA1,RA3
SETUP_ADC(ADC_CLOCK_INTERNAL);           //Configura o conversor AD interno
while(true)                                      //Loop principal
   {

   SET_ADC_CHANNEL(0);                  //Configura o canal de leitura 0
   delay_us(100);                             //Tempo de ajuste do canal (necessário) 
   ad0 = READ_ADC();                       //Faz a conversão AD e a salva na variável ad0
   printf(lcd_escreve,"\fS0=%lu",ad0); //Mostra valor da conversão do canal 0

   
   if (ad0>=511)                                
      { 
         Output_High(PIN_A5);  //Liga Rele
         }
   if (ad0<=510)                           
         {
         Output_Low(PIN_A5);  //desliga rele
         }
   
   delay_ms(300);           //Atraso de 1 segundo       
   }
}                             
