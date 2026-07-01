#include <p18F4550.h>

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

#define DIR_BOT0 TRISBbits.TRISB0	//Atribui o nome DIR_BOT0 ao pino 0 do registrador TRISB 
#define DIR_LED1 TRISDbits.TRISD0	//Atribui o nome de LED1 ao pino 0 do registrador TRISD

#define BOT0 PORTBbits.RB0			//Atribui o nome BOT0 ao pino 0 da porta B
#define LED1 PORTDbits.RD0			//Atribui o nome LED1 ao pino 0 da porta D

void main()
{
DIR_BOT0 = 1;            	//Direciona somente o pino 0 da porta B como entrada
DIR_LED1 = 0;			//Direciona somente o pino 0 da porta D como saída

while(1)
      {
	  if (BOT0 == 0)		//Se o botão for pressionado (se B0 for igual a '0')
	  	  LED1 = 1;		//Coloca em '1' o bit '0' da porta D (acende o LED)
	  else				//se não
	        LED1 = 0;		//Coloca em '0' o bit '0' da porta D (apaga o LED)
	  }
}  