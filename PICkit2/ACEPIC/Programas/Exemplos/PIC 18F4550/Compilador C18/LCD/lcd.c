#include <p18F4550.h>
#include <delays.h>
#include <stdio.h>

// Frequencia do oscilador = 8MHz
// Ciclo de máquina  = 1/(Fosc/4) = 0,5us
#pragma config FOSC = HS
#pragma config CPUDIV = OSC1_PLL2

#pragma config WDT = OFF 		//Desabilita o Watchdog Timer (WDT).
#pragma config PWRT = ON		//Habilita o Power-up Timer (PWRT).
#pragma config BOR = ON		//Brown-out Reset (BOR) habilitado somente no hardware.
#pragma config BORV = 1 		//Voltagem do BOR é 4,33V.
#pragma config PBADEN = OFF	//RB0,1,2,3 e 4 configurado como I/O digital.
#pragma config LVP = OFF		//Desabilita o Low Voltage Program.

#define D_EN TRISEbits.TRISE1	//Define o nome D_EN para o bit 1 do reg. TRISE (EN do LCD)
#define D_RS TRISEbits.TRISE0	//Define o nome D_RS para o bit 0 do reg. TRISE (RS do LCD)

#define D_D4 TRISDbits.TRISD4 	//Define o nome D_D4 para o bit 4 do reg. TRISD (dado 4 do LCD)
#define D_D5 TRISDbits.TRISD5 	//Define o nome D_D5 para o bit 5 do reg. TRISD (dado 5 do LCD)
#define D_D6 TRISDbits.TRISD6 	//Define o nome D_D6 para o bit 6 do reg. TRISD (dado 6 do LCD)
#define D_D7 TRISDbits.TRISD7 	//Define o nome D_D7 para o bit 7 do reg. TRISD (dado 7 do LCD)

#define EN PORTEbits.RE1		//Define o nome EN para o bit 1 da porta E (EN do LCD)
#define RS PORTEbits.RE0		//Define o nome RS para o bit 0 da porta E (RS do LCD)

#define D4 PORTDbits.RD4 		//Define o nome D4 para o bit 4 da porta D (dado 4 do LCD)
#define D5 PORTDbits.RD5 		//Define o nome D5 para o bit 5 da porta D (dado 5 do LCD)
#define D6 PORTDbits.RD6 		//Define o nome D6 para o bit 6 da porta D (dado 6 do LCD)
#define D7 PORTDbits.RD7 		//Define o nome D7 para o bit 7 da porta D (dado 7 do LCD)

void lcd_comando(unsigned char cmd)
{
D7 = cmd>>7;		//Desloca em 7 posições a variável cmd e armazena em D7
D6 = cmd>>6;		//Desloca em 6 posições a variável cmd e armazena em D6
D5 = cmd>>5;		//Desloca em 5 posições a variável cmd e armazena em D5
D4 = cmd>>4;		//Desloca em 4 posições a variável cmd e armazena em D4

EN = 1;				//Coloca em 1 o bit RE1 (EN) 
EN = 0;				//Coloca em 0 o bit RE1 (EN)

D7 = cmd>>3;		//Desloca em 3 posições a variável cmd e armazena em D3
D6 = cmd>>2;		//Desloca em 2 posições a variável cmd e armazena em D2
D5 = cmd>>1;		//Desloca em 1 posições a variável cmd e armazena em D1
D4 = cmd;

EN = 1;				//Coloca em 1 o bit RE1 (EN) 
EN = 0;				//Coloca em 0 o bit RE1 (EN)
}

void lcd_envia_byte(unsigned char control, unsigned char dado)
{
RS = 0;				//Coloca em 0 o bit RE0 (RS)
RS = control;		//Coloca em 0 ou 1 o bit RE0 (RS) dependendo de 'control'
Delay100TCYx(2);	//Delay de aproximadamente 100us (cristal 8MHz)
EN = 0;				//Coloca em 0 o bit RE1 (EN)
lcd_comando(dado);	//desvia para a função lcd_comando com o argumento 'dado'
}

void lcd_escreve(const rom char *matriz_lcd)
{
while (*matriz_lcd!=0)		//Enquanto a posição apontada pela variável
							//matriz_lcd for diferente de 0 
	{
	lcd_envia_byte(1,*matriz_lcd); 	//Desvia para a função lcd_envia_byte com
									//o argumento 1 e o apontamento da variável
									//matriz_lcd
	matriz_lcd++;					//incrementa a posição do apontado matriz_lcd
	}
}

void lcd_inicio()
{
char conta;			//Declaração da variável conta com 8 bits
	
D_RS = 0;			//Direciona o pino 0 da porta E como saída
D_EN = 0;			//Direciona o pino 1 da porta E como saída
D_D4 = 0;			//Direciona o pino 4 da porta D como saída
D_D5 = 0;			//Direciona o pino 5 da porta D como saída
D_D6 = 0;			//Direciona o pino 6 da porta D como saída
D_D7 = 0;			//Direciona o pino 7 da porta D como saída

EN = 0;				//Coloca em 0 o bit RE1(EN)
RS = 0;				//Coloca em 0 o bit RE0(RS)
D4 = 0;				//Coloca em 0 o bit RD4(D4)
D5 = 0;				//Coloca em 0 o bit RD5(D5)
D6 = 0;				//Coloca em 0 o bit RD6(D6)
D7 = 0;				//Coloca em 0 o bit RD7(D7)

Delay10KTCYx(3);	//Gera delay de 15ms (30000 ciclos de máquina) 
					//Delay = 15m * 2M = 30000

//desvia para a função lcd_comando como o argumento 0x03 por 3 vezes 
//em intervalos de 5ms. 
for (conta = 1; conta <= 3; conta++)
	{
	lcd_comando(0x03);		//desvia para a função lcd_comando com o
							//argumento 0x03
	Delay10KTCYx(1);		//Gera delay de 5ms (10000 ciclos de máquina)
     }

lcd_envia_byte(0,0x28);		//desvia p/lcd_envia_byte com os arg. 0 e 0x28
lcd_envia_byte(0,0x0C);		//desvia p/lcd_envia_byte com os arg. 0 e 0x0C
Delay1KTCYx(4); 			//Gera atraso de 1ms;
lcd_envia_byte(0,0x01);		//desvia p/lcd_envia_byte com os arg. 0 e 0x01
lcd_envia_byte(0,0x06);		//desvia p/lcd_envia_byte com os arg. 0 e 0x06
Delay10KTCYx(1);			//Gera delay de 5ms (10000 ciclos de máquina)
}

void main()
{

ADCON1 = 0x0F;				//Desabilita todos os canais AD

lcd_inicio();					//desvia para a função lcd_inicio

lcd_escreve("     ACEPIC     ");	//desvia para a função lcd_escreve com
								//a palavra ACEPIC que será escrita
								//no LCD;

while(1);						//Loop principal
}