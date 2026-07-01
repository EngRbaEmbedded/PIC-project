#include <p18F4550.h>
#include <timers.h>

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

char conta;

#pragma code int_pr = 0x000008	//vetor de interrupção de alta prioridade
#pragma interrupt trata_TIMER0	/*Define a função trata_TIMER0 p/tratamento da
								...interrupção do Timer 0*/
void trata_TIMER0(void)		//Função trata_TIMER0
{
conta++;				//Incrementa a variável conta
if (conta>=40)			//Se a variável conta >= 40 (1000 ms)
   {		
    	PORTD = ~PORTD;	//Inverte o estado da porta D
	conta = 0;			//Zera a variável conta
   }
INTCONbits.TMR0IF = 0;	//Limpa o flag da interrupção do timer 0
WriteTimer0(61);		//Retoma o valor inicial do Timer 0
}

void main()
{
TRISD = 0x00;				//Faz toda a porta D como saída
PORTD = 0x00;				//Zera a porta D

OpenTimer0(TIMER_INT_ON		//Habilita a interrupção do Timer 0
			&T0_8BIT			//Modo de operação 8 bits
			&T0_SOURCE_INT	//Clock pelo ciclo de máquina
			&T0_PS_1_256);		//prescaler 1:256

INTCONbits.GIEH = 1;	/*Configura o registrador INTCON
                                  GIE = 1 (bit7) -> Habilita a interrupção global*/

WriteTimer0(61);                 //Valor Inicial para o timer 0


while(1)
	{
	}
}