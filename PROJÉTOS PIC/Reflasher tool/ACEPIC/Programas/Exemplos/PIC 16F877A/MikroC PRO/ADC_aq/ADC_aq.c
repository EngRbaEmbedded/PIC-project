sbit LCD_RS at RE0_bit;
sbit LCD_EN at RE1_bit;
sbit LCD_D4 at RD4_bit;
sbit LCD_D5 at RD5_bit;
sbit LCD_D6 at RD6_bit;
sbit LCD_D7 at RD7_bit;

sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D4_Direction at TRISD4_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D7_Direction at TRISD7_bit;

void main()
{
unsigned int ad0, ad1, ad3;           //variáveis que receberão o valor da conversão A/D
char txt[7];                          //variável que receberá o valor convertido em
                                       //...inteiro para string

ADCON1 = 0X04;    //Aciona os canais AD 0, 1 e 3
TRISA3_bit = 1;   //Direciona o Pino 3 da Porta A como entrada

TRISC1_bit = 0;  //Direciona o pino 1 da porta C como sáida
TRISC2_bit = 0;  //Direciona o pino 2 da porta C como sáida

Lcd_Init();                 //Inicia o LCD

Lcd_Cmd(_LCD_CLEAR);        //Limpa o LCD
Lcd_Cmd(_LCD_CURSOR_OFF);   //Desliga o cursor

LCD_Out(1,6,"ACEPIC");         /*Escreve a mensagem na primeira linha,
                               ...à partir da coluna 5*/
LCD_Out(2,2,"TEC. E TREIN.");  /*Escreve a mensagem na segunda linha,
                               ...à partir da coluna 2*/
delay_ms(2000);                //atraso de 2 segundos

PORTC.F1 = 0;          //Desliga o aquecimento
PORTC.F2 = 1;          //Liga a ventoinha

Lcd_Cmd(_LCD_CLEAR);   //Limpa o LCD

while(1)                   //Loop principal
     {
     ad3 = ADC_READ(3);

       if (ad3<=55)
        {
        PORTC.F2 = 0;
        PORTC.F1 = 1;
        }
     if (ad3>=80)
        {
        PORTC.F1 = 0;
        PORTC.F2 = 1;
        }

     IntToStr(ad3,txt);       /*Comando de conversão de um valor inteiro para
                              ...uma string.*/

     LCD_Out(1, 1, "A3 =");  /*Escreve a mensagem na linha 1 à partir da
                             ...coluna 1 */
     LCD_Out(1, 5, txt);     //Escreve o valor da conversão AD na coluna 5

     delay_ms(500);          //Atraso de 500ms

     }
}
