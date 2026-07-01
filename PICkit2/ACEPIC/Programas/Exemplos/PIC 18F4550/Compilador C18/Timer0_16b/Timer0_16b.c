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

void int_timer0(void);				//Protótipo da função de tratamento da interrupção do Timer 0

char conta=0;   					//Variável de controle de tempo 

#pragma code int_pr = 0x08	//vetor de interrupção de alta prioridade
void int_pr(void)
{
	_asm GOTO int_timer0 _endasm //Desvia para a função int_timer0
}
#pragma code

#pragma interrupt int_timer0
void int_timer0(void)		//Função int_timer0 (tratamento da interrupção)
{
conta++;				//A cada 25 ms a variável conta é incrementada
//Inverte a situação dos pinos 0, 1, 2 e 3 da porta D
PORTDbits.RD0 = ~PORTDbits.RD0;
PORTDbits.RD1 = ~PORTDbits.RD1;
PORTDbits.RD2 = ~PORTDbits.RD2;
PORTDbits.RD3 = ~PORTDbits.RD3;
if (conta>=2)			//Se esta for >= 2, segue o código abaixo
   {
      //Inverte a situação dos pinos 4, 5, 6 e 7 da porta D
     	PORTDbits.RD4 = ~PORTDbits.RD4;
	PORTDbits.RD5 = ~PORTDbits.RD5;
	PORTDbits.RD6 = ~PORTDbits.RD6;
	PORTDbits.RD7 = ~PORTDbits.RD7;
	conta = 0;			//Zera a variável conta
   }
INTCONbits.TMR0IF = 0;	//Zera o flag de controle da interrupção
TMR0H = 0x67;            //Valor inicial para a parte alta do TIMER 0
TMR0L = 0x6A;            //Valor Inicial para a parte baixa do TIMER 0

}

void main()
{
TRISD = 0x00;			//Faz toda a porta D como saída
PORTD = 0x0F;			//Zera toda a porta D, apagando os LEDS

T0CON = 0b10000111;      /*Configura o Registrador T0CON
                                       TMR0ON = 1 -> Habilita o TIMER 0
                                       T08BIT = 0 -> TIMER 0 no modo 16 bits
                                       T0CS = 0 -> Incremento pelo ciclo de máquina
                                        ...0,5us para o cristal de 8MHz.
                                       T0SE = 0 -> Incremento na orda de subida.
                                       PSA = 0 -> Prescale aplicado ao Timer 0
                                       PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/

INTCON = 0b10100000;     /*Configura o registrador INTCON
                                     GIE = 1 (bit7) -> Habilita a interrupção global
                                     TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                                     TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */

TMR0H = 0x67;            //Valor inicial para a parte alta do TIMER 0
TMR0L = 0x6A;            //Valor Inicial para a parte baixa do TIMER 0

while(1)
	{
	}
}