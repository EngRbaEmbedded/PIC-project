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

unsigned int ad;		//Variável para armazenar o valor da conversão AD
char txt[7];			//Matriz de armazenamento da conversão de inteiro para string

void main()
{
ADCON1 = 0x0E;      		//Habilita o canal 0 do AD
TRISA  = 0xFF;      		//Faz PORTA como entrada

Pwm1_Init(10000);   		//Indica ao PWM o funcionamento com frequencia de 10KHz
Pwm1_Start();       		//Inicializa o modo PWM

Lcd_Init();   	//Configura o LCD
Lcd_Cmd(_LCD_CLEAR);
Lcd_Cmd(_LCD_CURSOR_OFF);                			//Desliga o cursor

while(1) {
          ad = ADC_Read(0);            		/*Faz a leitura da conversão AD e
                                       				...armazena na variável 'ad'.*/
          Pwm1_Set_Duty(ad/4);       		//Modifica o Duty_cycle
          ad = ((ad /4) * 100) / 255;  		/*Faz com que o valor do AD seja mostrado
                                       				...com 0 a 100%*/
          IntToStr(ad,txt);            			/*Converte a variável inteira 'ad'
                                       				...na variável texto txt(matriz)*/
          Lcd_Out(1, 1, "Duty = ");  		// Escreve na linha 1 do LCD
          Lcd_Out(1, 7, txt);        		// Escreve o valor de Duty no LCD
         }
}

