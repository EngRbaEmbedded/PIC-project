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

char conta=0;

#pragma code int_pr = 0x000008	//vetor de interrupção de alta prioridade
#pragma interrupt trata_TIMER0	/*Define a função trata_TIMER0 p/tratamento da
								...interrupção do Timer 0*/
void trata_TIMER0(void)		//Função trata_TIMER0
{
	PORTD = ~PORTD;	//Inverte o estado da porta D

	INTCONbits.TMR0IF = 0;	//Limpa o flag de interrupção do Timer 0
	TMR0L = 250;                 	//Valor Inicial para o timer 0
}



void main()
{
TRISD = 0x00;			//Faz toda a porta D como saída
PORTD = 0x00;			//Zera toda a porta D (Apaga os LEDs)

T0CON = 0b11101000;      	/*Configura o Registrador T0CON
                                       		TMR0ON = 1 -> Habilita o TIMER 0
                                       		T08BIT = 1 -> TIMER 0 no modo 8 bits
                                       		T0CS = 1 -> Incremento pelo sinal externo
                                        	...0,5us para o cristal de 8MHz.
                                       		T0SE = 0 -> Incremento na borda de subida.
                                       		PSA = 1 -> Prescaler habilitado
                                       		PS2, PS1 e PS0 = 0*/

INTCON = 0b10100000;     	/*Configura o registrador INTCON
                                     		GIE = 1 (bit7) -> Habilita a interrupção global
                                     		TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                                     		TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 
                                                ...desligado */

TMR0L = 250;                 	//Valor Inicial para o timer 0




while(1);
}
