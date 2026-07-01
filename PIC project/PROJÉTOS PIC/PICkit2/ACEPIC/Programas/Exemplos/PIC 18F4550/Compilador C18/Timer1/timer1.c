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

void int_timer1(void);    //Protótipo da função de tratamento da interrupção do Timer1

char conta = 0;

#pragma code int_pr = 0x08		//vetor de interrupção de alta prioridade
void int_pr(void)
{
_asm GOTO int_timer1 _endasm	//Desvia para a função int_timer1
}
#pragma code

#pragma interrupt int_timer1
void int_timer1(void)
{
conta++;
if(conta>=4)
  {
   PORTD = ~PORTD;		//Inverte o estado da porta D
   conta=0;
  } 	
PIR1bits.TMR1IF = 0;	//Limpa o flag de interrupção do Timer 1
WriteTimer1(3036);		//Retorna o valor inicial ao registrador Timer 1
}



void main()
{
TRISD = 0x00;				//Faz toda a porta D como saída
PORTD = 0x00;				//Zera toda a porta D (Apaga os LEDs)

OpenTimer1(TIMER_INT_ON		//Habilita a interrupção do Timer 0
	          &T1_16BIT_RW			//Habilita o modo de operação em 8 bits
	          &T1_SOURCE_INT	//Fonte de clock externa
		    &T1_OSC1EN_OFF
		    &T1_SYNC_EXT_OFF
		    &T1_PS_1_8);		//Prescaler de 1:1 ou PSA = 1

INTCONbits.GIEH = 1;		/*Configura o registrador INTCON
                                  	GIE = 1 (bit7) -> Habilita a interrupção global*/
INTCONbits.PEIE = 1;

WriteTimer1(3036);                 //Valor Inicial para o timer 0

while(1)
	{
	}
}