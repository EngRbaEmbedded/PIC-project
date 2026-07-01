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

char conta=0;						//Variável de controle do tempo para o Timer 0

#pragma interrupt trata_INT0		/*define a função trata_INT0 como rotina de tratamento
								      ... da interrupção externa*/
void trata_INT0(void)				//Função trata_INT0
{
INTCONbits.INT0IF = 0;				//Zera o flag da interrupção externa
PORTDbits. RD0 = ~PORTDbits.RD0;	//muda o estado do pino 0 da porta D
}

#pragma interrupt trata_TIMER0		/*define a função trata_INT0 como rotina de tratamento
								      ... da interrupção do Timer 0*/
void trata_TIMER0(void)			//Função trata_TIMER0
{
INTCONbits.TMR0IF = 0;				//zera o flag da interrupção do Timer 0
conta++;							//Incrementa a variável conta
if (conta>=20)						//Esta sendo >= 20
  {
  PORTDbits. RD1 = ~PORTDbits.RD1; //Muda o estado do pino 1 da porta D
  conta = 0;							//Zera a variável conta
  }
TMR0L = 61;                 			//Retoma o valor inicial para o timer 0
}


#pragma code isr = 0x000008	//vetor de interrupção de baixa prioridade
#pragma interrupt Mult_INT
void Mult_INT(void)				//função Mult_INT
{
	if (INTCONbits.INT0IF)  _asm BRA trata_INT0    _endasm   
     	if (INTCONbits.TMR0IF) _asm BRA trata_TIMER0 _endasm
}

void main()
{
TRISBbits.TRISB0 = 1;		//Configura o pino 0 da porta B como entrada
TRISD = 0x00;
PORTD = 0x00;

T0CON = 0b11000111;      /*Configura o Registrador T0CON
                                       TMR0ON = 1 -> Habilita o TIMER 0
                                       T08BIT = 1 -> TIMER 0 no modo 8 bits
                                       T0CS = 0 -> Incremento pelo ciclo de máquina
                                        ...0,5us para o cristal de 8MHz.
                                       T0SE = 0 -> Incremento na orda de subida.
                                       PSA = 0 -> Prescale aplicado ao Timer 0
                                       PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/

INTCON2bits.INTEDG0 = 0;	//Habilita interrupção externa na borda de descida

INTCON = 0b10110000;     /*Configura o registrador INTCON
                                     GIE = 1 (bit7) -> Habilita a interrupção global
                                     TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
						    INT0IE = 1 (bit 4)-> Habilita a interrupção externa	
                                     TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado 
						    INT0IF = 0 (bit 1) -> Flag de interrupção externa desligado*/

TMR0L = 61;                 //Valor Inicial para o timer 0



while(1)
	{
	}
}