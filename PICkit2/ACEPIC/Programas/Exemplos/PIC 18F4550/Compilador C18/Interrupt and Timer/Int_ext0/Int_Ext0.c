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


#pragma code int_h = 0x000008	//vetor de interrupção de baixa prioridade
#pragma interrupt INT_EXT0  /*define a função INT_EXT0 como rotina de tratamento
								... da interrupção de baixa prioridade*/
void INT_EXT0(void)			//função INT_TEXT0
{
   INTCONbits.INT0IF = 0;		//Limpa o flag de interrupção externa
   PORTD = ~PORTD;				//inverte o estado da PORTA D
}

void main()
{
TRISBbits.TRISB0 = 1;		//Configura o pino 0 da porta B como entrada
TRISD = 0x00;
PORTD = 0x00;

INTCONbits.INT0IE = 1;		//Habilita interrupção externa INT0
INTCON2bits.INTEDG0 = 0;	//Habilita interrupção na borda de descida

INTCONbits.GIE = 1;		//Habilita todas as interrupções de alta prioridade

while(1)
	{
	}
}