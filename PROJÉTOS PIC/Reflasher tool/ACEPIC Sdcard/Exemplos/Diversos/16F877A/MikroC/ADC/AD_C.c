#include "LCD8B.C"               //Diretiva de inclusão do arquivo LCD8B.c

void main()
{
unsigned int ad;                 //variável que receberá o valor da conversão A/D
char txt[7];                     //variável que receberá o valor convertido em
                                 //...inteiro para string

TRISA.F0 = 1;                    //Direciona o Pino 0 da Porta A como entrada
ADCON1 = 0X0E;                   //Desliga todos os conversores AD


LCD_INI();                       //Chama a função LCD_INI
LCD_Write(1,5,"ACEPIC");         //Chama a função LCD_Write para escrever a
                                 //...mensagem na primeira linha, à partir
                                 //...da coluna 5
LCD_Write(2,2,"TEC. E TREIN.");  //Chama a função LCD_Write para escrever a
                                 //...mensagem na segunda linha, à partir da
                                 //...coluna 2
delay_ms(2000);                  //atraso de 2 segundos
LCD_Clr();
while(1)                         //Loop principal
     {
     ad = Adc_Read(0);           //Coloca o resultado da conversão na variável ad

     IntToStr(ad,txt);           //Comando de conversão de um valor inteiro para
                                 //...uma string.

     LCD_Write(1, 1, "AD = ");   //Escreve a mensagem na linha 1 à partir da
                                 //...coluna 1

     LCD_Write(1, 5, txt);       //Escreve o valor da conversão AD na coluna 5
     
     delay_ms(500);              //Atraso de 500ms

     }
}