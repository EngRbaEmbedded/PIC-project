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
#pragma interrupt trata_TIMER3	/*Define a função trata_TIMER3 p/tratamento da
								...interrupção do Timer 3*/
void trata_TIMER3(void)		//Função trata_TIMER3

{
conta++;			//Incrementa a variável conta	
if(conta>=4)			//Se conta >= 4
  {
   PORTD = ~PORTD;		//Inverte o estado da porta D
   conta=0;			//Zera a variável conta
  } 	
PIR2bits.TMR3IF = 0;		//Limpa o flag de interrupção do Timer 3

TMR3L = 0xDC;                 //Valor Inicial para o timer 3
TMR3H = 0x0B;
}



void main()
{
TRISD = 0x00;				//Faz toda a porta D como saída
PORTD = 0x00;			//Zera toda a porta D (Apaga os LEDs)

T3CON = 0b00110101;		/*RD16 = 0 -> Modo de escrita/leitura em 8 bits
							T3CCP2 = 0;
							T3CKPS1, T3CKPS0 = 1 -> Prescaler 1:8
							T3CCP1 = 0;
							/T3SYNC = 1 -> Sincronismo desligado
							TMR3CS = 0 -> Incremento pelo ciclo de máquina
							TMR3ON = 1 -> Habilita a contagem do timer 3*/

PIE2bits.TMR3IE = 1;

INTCONbits.GIEH = 1;		/*Configura o registrador INTCON
                                  		GIE = 1 (bit7) -> Habilita a interrupção global*/
INTCONbits.PEIE = 1;		//PEIE= 1(bit6) -> Habilita a interrupção de periféricos

TMR3L = 0xDC;                 //Valor Inicial para o timer 3
TMR3H = 0x0B;

while(1);
	
}
