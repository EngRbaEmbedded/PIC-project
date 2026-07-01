#include <p18F4550.h>
#include <adc.h>
#include <delays.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>


#include "lcd_4b.h"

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


unsigned char buf_lcd[16];
unsigned long tensao;

unsigned int amostra_AN0()
{
unsigned int nr_amostras;		//Variável de controle par ao número de amostras
unsigned long valor_ADC=0;	//Armazena o valor somado da conversão

for (nr_amostras=0;nr_amostras<256;nr_amostras++)
	{
	ConvertADC();					//Inicia conversão AD
	while(BusyADC());				//Aguarda o fim da conversão
		valor_ADC += ReadADC();	//Armazena o resultado da conversão
	}

valor_ADC = valor_ADC/256;

return(valor_ADC);				//Retorna o resultado total dividido por 256
}
	

void main()
{
unsigned long ADC;				//Armazena o valor da conversão AD

OpenADC(ADC_FOSC_2			//Fosc = 8MHz, Tad = 2us
		 &ADC_RIGHT_JUST		//Resultado justificado para a direita
		 &ADC_12_TAD,			//Configuração do tempo de aquisição automático (2*TAD = 4us)
		 ADC_INT_OFF,			//Interrupção desabilitada
		 ADC_1ANA);			//Habilita somente o canal AN0

ADCON1 = 0x0E;					//Configura somente o canal 0 como canal Analógico
								//Configura VRef+ = VDD
								//Configura VRef- = VSS

SetChanADC(ADC_CH0);			//Seleciona o canal 0 (AN0)
Delay10TCYx(5);				//Delay de 50 ciclos de máquina (25us)

TRISAbits.TRISA0 = 1;			//Configura o pino AN0 como entrada
TRISDbits.TRISD0 = 0;

lcd_inicio();						//Inicializa LCD
lcd_escreve("  Conversor AD  ");	//Escreve mensagem na primeira linha do LCD.

while(1)
	{
	ADC = amostra_AN0();
      tensao = (ADC*5000)/1023;
      if (tensao > 2500) PORTDbits.RD0 = 1;
      else PORTDbits.RD0 = 0;
      sprintf(buf_lcd,"Tensao = %04ld mV",tensao);
      lcd_posicao(2,1);
      lcd_escreve_bf(buf_lcd);
	}



}