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

char conta_500=0, conta_1000=0;   //Variáveis de controle de tempo 

#pragma code int_pr = 0x08	//vetor de interrupção de alta prioridade
void int_pr(void)
{
	_asm GOTO int_timer0 _endasm //Desvia para a função int_timer0
}
#pragma code

#pragma interrupt int_timer0
void int_timer0(void)		//Função int_timer0 (tratamento da interrupção)
{
conta_500++;				//A cada 25 ms a variável conta_500 é incrementada
if (conta_500>=20)			//Se esta for >= 20, segue o código abaixo
   {
     conta_1000++;			//Incrementa a variável conta_1000	
     if (conta_1000>=2)		//Se esta for >= 2, segue abaixo
        {
         PORTDbits.RD0 = ~PORTDbits.RD0;	//Inverte o estado do pino RD0
         conta_1000 = 0;					//Zera a variável conta_1000
        }
    	PORTDbits.RD1 = ~PORTDbits.RD1;	//Inverte a posição do pino RD1
	conta_500 = 0;						//Zera a variável conta_500
   }
INTCONbits.TMR0IF = 0;	//Zera o flag de controle da interrupção
TMR0L = 61;                 //Valor Inicial para o timer 0 	
}

void main()
{
TRISD = 0x00;			//Faz toda a porta D como saída
PORTD = 0x00;			//Zera toda a porta D, apagando os LEDS

T0CON = 0b11000111;      /*Configura o Registrador T0CON
                                       TMR0ON = 1 -> Habilita o TIMER 0
                                       T08BIT = 1 -> TIMER 0 no modo 8 bits
                                       T0CS = 0 -> Incremento pelo ciclo de máquina
                                        ...0,5us para o cristal de 8MHz.
                                       T0SE = 0 -> Incremento na orda de subida.
                                       PSA = 0 -> Prescale aplicado ao Timer 0
                                       PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/

INTCON = 0b10100000;     /*Configura o registrador INTCON
                                     GIE = 1 (bit7) -> Habilita a interrupção global
                                     TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                                     TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */

TMR0L = 61;                 //Valor Inicial para o timer 0


while(1)
	{
	}
}