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
unsigned int ad;   	//variáveis que receberão o valor da conversão A/D
char txt[7];          	        //variável que receberá o valor convertido em
                               	//...inteiro para string

//TRISA.F0 = 1;                	//Direciona o Pino 0 da Porta A como entrada
ADCON1 = 0X0E;         		//Desliga todos os conversores AD mantendo somente o canal 0

Lcd_Init();                       		//Chama a função LCD_INI

Lcd_Cmd(_LCD_CLEAR);          //Limpa o LCD
Lcd_Cmd(_LCD_CURSOR_OFF);

LCD_Out(1,5,"ACEPIC");     		//Chama a função LCD_Write para escrever a
                                 			//...mensagem na primeira linha, à partir da coluna 5
LCD_Out(2,2,"TEC. E TREIN.");  	//Chama a função LCD_Write para escrever a
                                 			//...mensagem na segunda linha, à partir da coluna 2
delay_ms(2000);                  		//atraso de 2 segundos
Lcd_Cmd(_LCD_CLEAR);  				//Limpa o Display

while(1)                        			//Loop principal
     {
     ad = Adc_Read(0);          		//Coloca o resultado da conversão na variável ad

     IntToStr(ad,txt);           		//Comando de conversão de um valor inteiro para
                                 		//...uma string.

     LCD_Out(1, 1, "AD=");   	//Escreve a mensagem na linha 1 à partir da
                                //...coluna 1
     LCD_Out(1, 5, txt);       		//Escreve o valor da conversão AD na coluna 5

                             		//...uma string.
     

     delay_ms(500);              		//Atraso de 500ms
     }
}

