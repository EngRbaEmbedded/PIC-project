#include <p18F4520.h>

// Frequencia do oscilador = 8MHz
// Ciclo de máquina  = 1/(Fosc/4) = 0,5us

#pragma config OSC = HS        	//Configura o oscilador a cristal 
#pragma config WDT = OFF  		//Desabilita o Watchdog Timer (WDT).
#pragma config PWRT = ON   	//Habilita o Power-up Timer (PWRT).
#pragma config BOREN = ON		//Habilita Brown-out reset 
#pragma config BORV = 1        	//Tensão do BOR é 4,33V.
#pragma config PBADEN = OFF 	//RB0,1,2,3 e 4 configurado como I/O digital.
#pragma config LVP = OFF       	//Desabilita o Low Voltage Program.

void main()
{
TRISBbits.TRISB0 = 1;		//Direciona somente o pino 0 da porta B como entrada
TRISDbits.TRISD0 = 0;		//Direciona somente o pino 0 da porta D como saída

while(1)
      {
	  if (PORTBbits.RB0 == 0)	//Se o botão for pressionado (se B0 for igual a '0')
	  	  PORTDbits.RD0 = 1;	//Coloca em '1' o bit '0' da porta D (acende o LED)
	  else						//Se não (se o botão não foi ou não estiver pressionado)
	        PORTDbits.RD0 = 0;	//Coloca em '0' o bit '0' da porta D (apaga o LED).
	  }
}  
	  