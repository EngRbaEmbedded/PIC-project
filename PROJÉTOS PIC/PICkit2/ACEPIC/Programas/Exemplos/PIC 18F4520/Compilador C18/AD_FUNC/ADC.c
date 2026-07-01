#include <p18F4520.h>
#include <adc.h>
#include <delays.h>
#include <stdio.h>

#include "lcd_4b.h"

unsigned long res_ad;
unsigned long tensao;
char buf_lcd[16];
unsigned long res_temp;


// Frequencia do oscilador = 8MHz
// Ciclo de máquina  = 1/(Fosc/4) = 0,5us
#pragma config OSC = HS                //Configura o oscilador a cristal 
 #pragma config WDT = OFF            //Desabilita o Watchdog Timer (WDT).
 #pragma config PWRT = ON           //Habilita o Power-up Timer (PWRT).
 #pragma config BOREN = ON         //Habilita Brown-out reset 
 #pragma config BORV = 1              //Tensão do BOR é 4,33V.
 #pragma config PBADEN = OFF     //RB0,1,2,3 e 4 configurado como I/O digital.
 #pragma config LVP = OFF             //Desabilita o Low Voltage Program.

void main()
{

OpenADC(ADC_FOSC_8
		  & ADC_RIGHT_JUST
		  & ADC_4_TAD,
		  ADC_CH0
		  & ADC_INT_OFF
		  & ADC_VREFPLUS_VDD 
		  & ADC_VREFMINUS_VSS,
		   ADC_2ANA);
		  
//ADCON1 = 0x0D;

TRISAbits.TRISA0 = 1;
TRISAbits.TRISA1 = 1;


lcd_inicio();
		  		
while(1)
		{
           SetChanADC(ADC_CH0);

		ConvertADC();
		while(BusyADC());
		res_ad = ReadADC();

		tensao = (res_ad*5000) / 1023;

		sprintf(buf_lcd,"AN0 = %04ld mv   ",tensao);
           lcd_posicao(1,1);
           lcd_escreve_bf(buf_lcd);

		Delay10KTCYx(40);  //200ms


           SetChanADC(ADC_CH1);

		ConvertADC();
		while(BusyADC());
		res_temp = ReadADC();

		tensao = (res_temp*5000) / 1023;

		sprintf(buf_lcd,"AN1 = %04ld mv   ",tensao);
           lcd_posicao(2,1);
           lcd_escreve_bf(buf_lcd);

		Delay10KTCYx(40);  //200ms


    		}         

}