#include <p18F4550.h>
#include <timers.h>			//Inclui a biblioteca de função para os timers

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

void int_timer0(void);    //Protótipo da função de tratamento da interrupção do Timer0

char conta=0;

#pragma code int_pr = 0x08		//vetor de interrupção de alta prioridade
void int_pr(void)
{
_asm GOTO int_timer0 _endasm	//Desvia para a função int_timer0
}
#pragma code

#pragma interrupt int_timer0
void int_timer0(void)
{
PORTD = ~PORTD;	//Inverte o estado da porta D

INTCONbits.TMR0IF = 0;	//Limpa o flag de interrupção do Timer 0
WriteTimer0(250);		//Retorna o valor inicial ao registrador Timer 0
}



void main()
{
TRISD = 0x00;				//Faz toda a porta D como saída
PORTD = 0x00;			//Zera toda a porta D (Apaga os LEDs)

OpenTimer0(TIMER_INT_ON		//Habilita a interrupção do Timer 0
	          &T0_8BIT			//Habilita o modo de operação em 8 bits
	          &T0_SOURCE_EXT	//Fonte de clock externa
		    &T0_EDGE_RISE 		//Incremento na borda de subida
	          &T0_PS_1_1);		//Prescaler de 1:1 ou PSA = 1

INTCONbits.GIEH = 1;		/*Configura o registrador INTCON
                                  	GIE = 1 (bit7) -> Habilita a interrupção global*/

WriteTimer0(250);                 //Valor Inicial para o timer 0

while(1)
	{
	}
}
