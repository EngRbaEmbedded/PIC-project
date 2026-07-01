
 // Como podemos configurar a entrada analógica do conversor AD interno,
// caso queiramos utilizar os conversores AN0, AN1 e AN3.
// PROGRAMA:
#include<16F877A.h>    //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
#device ADC = 10       //Define 10 bits para o resultado da conversão AD 
#use delay (clock=8000000)  //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis
 
#include "LCD8B.c"     //Diretiva de inclusão do arquivo LCD8B.c ao projeto
long int ad0,ad1,ad3; //Variáves para armazenamento da conversão
 
void main()           //Função principal 
{                                  
lcd_ini();    /*Chamada à função lcd_ini()... Esta função é para a inicialização
               do LCD e está no arquivo LCD8B.c*/  
               
SETUP_ADC_PORTS(RA0_RA1_RA3_ANALOG); //Configurada as entradas analógicas RA0,RA1,RA3
SETUP_ADC(ADC_CLOCK_INTERNAL);   //Configurado o conversor AD interno
Output_High(PIN_C2);             //Liga ventoinha
while(true)                     //Loop principal
{
//sequencia sensor 0
SET_ADC_CHANNEL(0);             //Configurado o canal de leitura R0
delay_us(100);                  //Tempo de ajuste do canal (necessário) 
ad0 = READ_ADC();               //Faz a conversão AD e a salva na variável ad0
printf(lcd_escreve,"\fS0=%lu",ad0); //valor da conversão do sensor0
//sequencia sensor 1
SET_ADC_CHANNEL(1); //configura o canal de leitura R1
delay_us(100);
ad1 = READ_ADC();   //Faz a conversão AD e a salva na variável ad1
//printf(lcd_escreve,"\nS1=%lu",ad1);  //valor da conversão do sensor1
//sequencia sensor 3
SET_ADC_CHANNEL(3);            //configura o canal de leitura R1
delay_us(100);
ad3 = READ_ADC();              //Faz a conversão AD e a salva na variável ad3
printf(lcd_escreve,"\nS1=%lu - S3=%lu",ad1,ad3); //valor da conversão do sensor3 na sengunda linha
if (ad3>=80)             //Sendo ad3 >= 80...                 
   { 
   Output_High(PIN_C2); //Liga ventoinha
   Output_low(PIN_C1);  //Desliga aquecimento
   }
if (ad3<=55)            //Sendo <= 55...            
   {
   Output_High(PIN_C1); //liga aquecimento
   Output_low(PIN_C2);  //Desliga ventoinha
   }
   
delay_ms(1000);                //Atraso de 1 segundo       
}
}                             // fim
// o comando volt=(ad3=*5/)1022,

