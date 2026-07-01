unsigned int ad;		//Variável para armazenar o valor da conversão AD
char txt[7];			//Matriz de armazenamento da conversão de inteiro para string

sbit LCD_RS at RE0_bit;                 //Pino RS conectado ao pino 0 da porta E
sbit LCD_EN at RE1_bit;                 //Pino EN conectado ao pino 1 da porta E
sbit LCD_D7 at RD7_bit;                 //Pino de dado 7 conectado ao pino 7 da porta D
sbit LCD_D6 at RD6_bit;                 //Pino de dado 6 conectado ao pino 6 da porta D
sbit LCD_D5 at RD5_bit;                 //Pino de dado 5 conectado ao pino 5 da porta D
sbit LCD_D4 at RD4_bit;                 //Pino de dado 4 conectado ao pino 4 da porta D

// Direcionamento dos pinos
sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D7_Direction at TRISD7_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D4_Direction at TRISD4_bit;

void main()
{
ADCON1 = 0x0E;      		//Habilita o canal 0 do AD
TRISA0_Bit  = 1;      		//Faz Pino 0 da da PORTA A como entrada

PWM1_Init(1000);   		//Indica ao PWM o funcionamento com frequencia de 1KHz
PWM1_Start();       		//Inicializa o modo PWM

Lcd_Init();                         //Inicializa e configura o LCD
Lcd_Cmd(_LCD_CURSOR_OFF);                           //Desliga o cursor do LCD
Lcd_Out(1, 1, "Duty = ");                           //Escreve a palavra 'Duty ='
Lcd_Chr(1, 12, 0x25);                               //Escreve o símbolo '%'

while(1) {
          ad = ADC_Read(0);            		/*Faz a leitura da conversão AD e
                                       				...armazena na variável 'ad'.*/
          PWM1_Set_Duty(ad/4);       		//Modifica o Duty_cycle
          ad = ((ad /4) * 100) / 255;  		/*Faz com que o valor do AD seja mostrado
                                       				...com 0 a 100%*/
          IntToStr(ad,txt);            			/*Converte a variável inteira 'ad'
                                       				...na variável texto txt(matriz)*/
          //Escreve o valor convertido no LCD
          Lcd_Chr(1,8,txt[3]);
          Lcd_Chr(1,9,txt[4]);
          Lcd_Chr(1,10,txt[5]);

         }
}
