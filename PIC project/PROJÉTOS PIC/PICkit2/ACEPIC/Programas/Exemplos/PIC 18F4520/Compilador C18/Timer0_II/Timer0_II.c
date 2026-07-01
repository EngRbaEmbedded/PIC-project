#include <p18F4520.h>
#include <timers.h>

// Frequencia do oscilador = 8MHz
// Ciclo de máquina  = 1/(Fosc/4) = 0,5us

#pragma config OSC = HS        	//Configura o oscilador a cristal 
#pragma config WDT = OFF  		//Desabilita o Watchdog Timer (WDT).
#pragma config PWRT = ON   	//Habilita o Power-up Timer (PWRT).
#pragma config BOREN = ON		//Habilita Brown-out reset 
#pragma config BORV = 1        	//Tensão do BOR é 4,33V.
#pragma config PBADEN = OFF 	//RB0,1,2,3 e 4 configurado como I/O digital.
#pragma config LVP = OFF       	//Desabilita o Low Voltage Program.

void int_timer0(void);				//Protótipo da função de tratamento da interrupção externa

char conta;

#pragma code int_pr = 0x08	//vetor de interrupção de alta prioridade
void int_pr(void)
{
	_asm GOTO int_timer0 _endasm
}
#pragma code

#pragma interrupt int_timer0
void int_timer0(void)
{
conta++;
if (conta>=40)
   {
    	PORTD = ~PORTD;
	conta = 0;
   }
INTCONbits.TMR0IF = 0;
WriteTimer0(61);
}

void main()
{
TRISD = 0x00;
PORTD = 0x00;

OpenTimer0(TIMER_INT_ON
			&T0_8BIT
			&T0_SOURCE_INT
			&T0_PS_1_256);

INTCONbits.GIEH = 1;	/*Configura o registrador INTCON
                                  GIE = 1 (bit7) -> Habilita a interrupção global*/

WriteTimer0(61);                 //Valor Inicial para o timer 0


while(1)
	{
	}
}