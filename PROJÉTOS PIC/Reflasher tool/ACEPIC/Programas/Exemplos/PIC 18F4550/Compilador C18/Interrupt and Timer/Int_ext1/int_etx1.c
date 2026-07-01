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

void int_ext1(void);				//Protótipo da função de tratamento da interrupção externa

#pragma code isr = 0x000008	//Vetor de interrupção de alta prioridade
#pragma interrupt trata_INT1	/*define a função trata_INT1 como rotina de tratamento
								... da interrupção externa 1*/
void trata_INT1(void)			//Função trata_INT1
{
INTCON3bits.INT1IF = 0;			//Limpa o flag da interrupção externa 1
PORTD = ~PORTD;				//Muda o estado da porta D
}


void main()
{
TRISBbits.TRISB1 = 1;		//Configura o pino 1 da porta B como entrada
TRISD = 0x00;				//Faz toda a porta D como saída
PORTD = 0x00;				//Limpa a porta D

INTCON3bits.INT1IE = 1;		//Habilita interrupção externa INT1
INTCON2bits.INTEDG1 = 0;	//Habilita interrupção na borda de descida
INTCON3bits.INT1IP = 1;		//Habilita alta prioridade		

INTCONbits.GIEH = 1;		//Habilita todas as interrupções de alta prioridade

while(1)
	{
	}
}