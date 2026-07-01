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

char conta = 0;	//Variável de controle para o tempo de 1 segundo


#pragma code int_pr = 0x000008	//vetor de interrupção de alta prioridade
#pragma interrupt trata_TIMER2	/*Define a função trata_TIMER2 p/tratamento da
								...interrupção do Timer 2*/
void trata_TIMER2(void)		//Função trata_TIMER2
{
conta++;			//Incrementa a variável conta	
if(conta>=40)			//Se conta >= 40
  {
   PORTD = ~PORTD;		//Inverte o estado da porta D
   conta=0;			//Zera a variável conta
  } 	
PIR1bits.TMR2IF = 0;		//Limpa o flag de interrupção do Timer 2
TMR2 = 0;		//Retorna o valor inicial ao registrador Timer 2
}



void main()
{
TRISD = 0x00;				//Faz toda a porta D como saída
PORTD = 0x00;				//Zera toda a porta D (Apaga os LEDs)

T2CON = 0b01100111;		/*Postcaler = 1:13
							TOUTPS3, TOUTPS2 = 1
							TOUTPS1, TOUTPS0 = 0
							TMR2ON = 1 -> Habilita o timer 2
							T2CKPS1, T2CKPS0 = 1 -> Prescaler = 1:16*/
PIE1bits.TMR2IE = 1;		//Habilita a interrupção do Timer 2

PR2 = 240;					//Valor inicial para o registrador PR2

INTCONbits.GIEH = 1;		/*Configura o registrador INTCON
                                  		GIE = 1 (bit7) -> Habilita a interrupção global*/
INTCONbits.PEIE = 1;		//PEIE= 1(bit6) -> Habilita a interrupção de periféricos

TMR2 = 0;                 //Valor Inicial para o timer 0

while(1);	
}
