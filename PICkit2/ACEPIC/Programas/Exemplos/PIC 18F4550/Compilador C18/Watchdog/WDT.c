#include <p18F4550.h>

// Frequencia do oscilador = 8MHz
// Ciclo de máquina  = 1/(Fosc/4) = 0,5us
#pragma config FOSC = HS
#pragma config CPUDIV = OSC1_PLL2

#pragma config WDT = ON  		//Habilita o Watchdog Timer (WDT).
#pragma config WDTPS = 2048	//Postcaler referente ao tempo de 8192ms
#pragma config PWRT = ON		//Habilita o Power-up Timer (PWRT).
#pragma config BOR = ON		//Brown-out Reset (BOR) habilitado somente no hardware.
#pragma config BORV = 1 		//Voltagem do BOR é 4,33V.
#pragma config PBADEN = OFF	//RB0,1,2,3 e 4 configurado como I/O digital.
#pragma config LVP = OFF		//Desabilita o Low Voltage Program.

void main()
{
TRISBbits.TRISB0 = 1;	//Faz com que o pino 0 da porta D seja entrada
TRISD = 0x00;			//Faz toda a porta D como saída
PORTD = 0x00;			//Apaga toda a porta D (Apaga os LEDs)

while(1)
	{
      if (PORTBbits.RB0 == 0)		//Se botão INT0/RB0 for pressionado
	    {
           if(PORTD == 0x00) 		//Se PORTD = 0 (leds apagados)
			PORTD = 0xFF;		//Faz PORTD = 0xFF (leds acesos)
		ClrWdt();				//Limpa o watchdog.
         }
	}
}
