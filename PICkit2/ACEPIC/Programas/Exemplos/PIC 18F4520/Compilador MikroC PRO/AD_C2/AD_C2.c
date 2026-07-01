sbit LCD_RS at RE0_bit;                 //Pino RS conectado ao pino 0 da porta E
sbit LCD_EN at RE1_bit;                 //Pino EN conectado ao pino 1 da porta E
sbit LCD_D7 at RD7_bit;                //Pino de dado 7 conectado ao pino 7 da porta D
sbit LCD_D6 at RD6_bit;                //Pino de dado 6 conectado ao pino 6 da porta D
sbit LCD_D5 at RD5_bit;                //Pino de dado 5 conectado ao pino 5 da porta D
sbit LCD_D4 at RD4_bit;                //Pino de dado 4 conectado ao pino 4 da porta D

// Direcionamento dos pinos
sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D7_Direction at TRISD7_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D4_Direction at TRISD4_bit;

long tensao;


void main()
{
unsigned long ad;           	//variável que receberá o valor da conversão A/D
char txt[7];                    //variável que receberá o valor convertido em
                                //...inteiro para string

TRISA.RA0 = 1;                	//Direciona o Pino 0 da Porta A como entrada
ADCON1 = 0X0E;         		//Desliga todos os conversores AD mantendo somente o canal 0

Lcd_Init();          		//Inicializa LCD
Lcd_Cmd(_LCD_CURSOR_OFF);       //Desliga o cursor do LCD

Lcd_Out(1, 5, "ACEPIC");        //Escreve a palavra ACEPIC na linha 1, à partir da coluna 5
Lcd_Out(2, 2, "TEC. E TREIN."); //Escreve a string na linha 2, à partir da coluna 2

delay_ms(2000);                 //atraso de 2 segundos

Lcd_cmd(_LCD_CLEAR);            //Limpa o LCD

while(1)                        //Loop principal
     {
     ad = Adc_Read(0);          	//Coloca o resultado da conversão na variável ad
     
     tensao = (ad * 5000) / 1023;       //Faz a conversão do ADC para o seu equivalente em volts
     
     WordToStr(tensao,txt);           	//Comando de conversão de um valor inteiro para
                                 	//...uma string.

     Lcd_Out(1,1,"AD = ");  //Escreve a string na linha 1, à partir da coluna 1
     Lcd_Out(1,11,"mV");    //Escreve a string na linha 1, à partir da coluna 11

     Lcd_Out(1,5,txt);      //Escreve o valor da conversão AD na coluna 5

     delay_ms(500);         //Atraso de 500ms
     }
}