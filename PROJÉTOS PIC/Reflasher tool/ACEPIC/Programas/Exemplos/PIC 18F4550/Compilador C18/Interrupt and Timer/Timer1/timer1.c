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

char conta = 0;					//Variável de controle para o Timer 1

#pragma code int_pr = 0x000008	//vetor de interrupção de alta prioridade
#pragma interrupt trata_TIMER1	/*Define a função trata_TIMER0 p/tratamento da
								...interrupção do Timer 0*/
void trata_TIMER1(void)		//Função trata_TIMER0
{
conta++;				//Incrementa a variável conta
if(conta>=4)			//Se conta >= 4
  {
   PORTD = ~PORTD;		//Inverte o estado da porta D
   conta=0;				//zera a variável conta
  } 	
PIR1bits.TMR1IF = 0;	//Limpa o flag de interrupção do Timer 1
TMR1L = 0XDC; 			//Retoma os valores iniciais aos registradores
TMR1H = 0X0B;			//... do timer 1
}


void main()
{
TRISD = 0x00;				//Faz toda a porta D como saída
PORTD = 0x00;				//Zera toda a porta D (Apaga os LEDs)

T1CON = 0b00110101;		/*RD16 = 0 -> Leitura e escrita em 8 bits
							T1RUN = 0
							T1CKPS1 e T1CKPS0 = 1 -> Prescaler 1:8
							T1OSCEN = 0 -> Oscilador externo desabilitado
							T1SYNC = 1 -> sinscronismo desligado
							TMR1CS = 0 -> incremento pelo ciclo de máquina
							TMR1ON = 1 -> habilita a operação do Timer 1*/   

PIE1bits.TMR1IE = 1;

INTCONbits.GIEH = 1;		/*Configura o registrador INTCON
                                  	GIE = 1 (bit7) -> Habilita a interrupção global*/
INTCONbits.PEIE = 1;

TMR1L = 0XDC; 				//Valores iniciais para os registradores
TMR1H = 0X0B;				//... do timer 1 

while(1);
}