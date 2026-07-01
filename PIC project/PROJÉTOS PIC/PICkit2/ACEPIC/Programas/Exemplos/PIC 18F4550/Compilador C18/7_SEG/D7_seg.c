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

char digito[10] =
               {0b00111111, 	//Dígito 0
                0b00000110, 	//Dígito 1
                0b01011011, 	//Dígito 2
                0b01001111, 	//Dígito 3
                0b01100110, 	//Dígito 4
                0b01101101, 	//Dígito 5
                0b01111101, 	//Dígito 6
                0b00000111, 	//Dígito 7
                0b01111111, 	//Dígito 8
                0b01101111  	//Dígito 9
               };
char conta=0;				//Variável de controle para os displays

#pragma code int_pr = 0x08	//vetor de interrupção de alta prioridade
#pragma interrupt int_TIMER0
void int_TIMER0(void)		//Função int_timer0 (tratamento da interrupção)
{
conta++;			//Incrementa a variável conta
if (conta>4) conta = 1;	//Se conta > 4, faz conta = 1

switch(conta)			//verifica o valor da variável conta
          {
      	case 1: PORTD = digito[0];	//Coloca na Porta D o valor referente ao 
                                                  //dígito 1
                       PORTA = 0X00;		//Liga o Display 1 e desliga os demais
				 PORTE = 0x01; 
                        break; 
		case 2: PORTD = digito[1];	//Coloca na Porta D o valor referente ao 
                                                                       //dígito 2
                        PORTE = 0X02;		//Liga o Display 2 e desliga os demais
                        break; 
		case 3: PORTD = digito[2];	//Coloca na Porta D o valor referente ao 
                                                                       //dígito 3
                        PORTE = 0X04;		//Liga o Display 3 e desliga os demais
                        break; 
		case 4: PORTD = digito[3];	//Coloca na Porta D o valor referente ao 
                                                                       //dígito 4
				  PORTE = 0x00;
                         PORTA = 0X20;		//Liga o Display 4 e desliga os demais
                        break; 
          }

INTCONbits.TMR0IF = 0;	//Zera o flag de controle da interrupção
TMR0L = 100;                 //Valor Inicial para o timer 0 	
}

void main()
{
ADCON1 = 0x0F;			//Faz todos os canais AD

TRISA = 0x00;			//Faz toda a porta A como saída	
TRISD = 0x00;			//Faz toda a porta D como saída
PORTD = 0x00;			//Zera toda a porta D
TRISE = 0x00;			//Faz toda a porta E como saída


T0CON = 0b11000100;      /*Configura o Registrador T0CON
                                       TMR0ON = 1 -> Habilita o TIMER 0
                                       T08BIT = 1 -> TIMER 0 no modo 8 bits
                                       T0CS = 0 -> Incremento pelo ciclo de máquina
                                        ...0,5us para o cristal de 8MHz.
                                       T0SE = 0 -> Incremento na orda de subida.
                                       PSA = 0 -> Prescale aplicado ao Timer 0
                                       PS2 = 1, PS1 = 0 e PS0 = 0 -> Prescale = 1:32*/

INTCON = 0b10100000;     /*Configura o registrador INTCON
                                     GIE = 1 (bit7) -> Habilita a interrupção global
                                     TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                                     TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */

TMR0L = 100;                 //Valor Inicial para o timer 0


while(1);
}