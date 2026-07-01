#include <p18F4550.h>
#include <delays.h>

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

unsigned int amostra_AN0();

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

unsigned long res_ad;
unsigned long tensao;
unsigned long d1, d2, d3, d4;

#pragma code int_pr = 0x08	//vetor de interrupção de alta prioridade
#pragma interrupt int_TIMER0
void int_TIMER0(void)		//Função int_timer0 (tratamento da interrupção)
{
conta++;			//Incrementa a variável conta
if (conta>4) conta = 1;	//Se conta > 4, faz conta = 1

switch(conta)			//verifica o valor da variável conta
          {
      	case 1: PORTD = digito[d1];	//Coloca na Porta D o valor referente ao 
                                                  //dígito 1
                       PORTA = 0X00;		//Liga o Display 1 e desliga os demais
				 PORTE = 0x01; 
                        break; 
		case 2: PORTD = digito[d2];	//Coloca na Porta D o valor referente ao 
                                                                       //dígito 2
                        PORTE = 0X02;		//Liga o Display 2 e desliga os demais
                        break; 
		case 3: PORTD = digito[d3];	//Coloca na Porta D o valor referente ao 
                                                                       //dígito 3
                        PORTE = 0X04;		//Liga o Display 3 e desliga os demais
                        break; 
		case 4: PORTD = digito[d4];	//Coloca na Porta D o valor referente ao 
                                                                       //dígito 4
				  PORTE = 0x00;
                         PORTA = 0X20;		//Liga o Display 4 e desliga os demais
                        break; 
          }

INTCONbits.TMR0IF = 0;	//Zera o flag de controle da interrupção
TMR0L = 100;                 //Valor Inicial para o timer 0 	
}

unsigned int amostra_AN0()
{
unsigned int nr_amostras;		//Variável de controle par ao número de amostras
unsigned long valor_ADC=0;	//Armazena o valor somado da conversão

for (nr_amostras=0;nr_amostras<200;nr_amostras++)
	{
	ADCON0bits.GO = 1;							//Inicializa a conversão
      while(ADCON0bits.GO);						//Aguarda o término da conversão
	valor_ADC += ADRES;			//Armazena o resultado da conversão
	}

valor_ADC = valor_ADC/200;		//Faz a média dos valores convertidos	

return(valor_ADC);				//Retorna o resultado total dividido por 256
}

void main()
{
TRISA = 0x00;			//Faz toda a porta A como saída	
TRISD = 0x00;			//Faz toda a porta D como saída
PORTD = 0x00;			//Zera toda a porta D
TRISE = 0x00;			//Faz toda a porta E como saída

TRISAbits.TRISA0 = 1; 	//Faz somente o bit 0 da porta A como entrada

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

//TRISAbits.TRISA0 = 1;	//Direciona o pino 0 da porta A como entrada
//TRISAbits.TRISA1 = 1;	//Direciona o pino 1 da porta A como entrada
		  
ADCON2 = 0b10100001;	/*ADFM1 = 1 -> Resultado da conversão AD justificado à direita
						-
						****Velocidade de aquisição em 8TAD
						ACQT2 = 1
						ACQT1 = 0
						ACQT0 = 0
						****Fonte de clock em Fosc/8
						ADCS2 = 0
						ADCS1 = 0
						ADCS0 = 1*/	
ADCON1 = 0b00001110;	/* -
						-
						VCFG1 = 0 -> Vref- = terra
						VCFG0 = 1 -> Vref+ = VDD
						*****Seleciona o canal AN0 como analógico
						PCFG3 = 1
						PCFG2 = 1
                      	           PCFG1 = 1
						PCFG0 = 0*/

		  
ADCON0 = 0b00000001;		/*Seleciona Canal 0 para conversão
							...e habilita o conversor AD*/


while(1)
	{
      res_ad = amostra_AN0();

	tensao = (res_ad*5000) / 1023;

      d1 = tensao / 1000;			//Dígito 1
      d2 = (tensao/100) % 10;	//Dígito 2
      d3 = (tensao/10) % 10;		//Dígito 3
      d4 = (tensao/1) % 10;		//Dígito 4
      Delay10KTCYx(200);   		//Gera um delay de 500ms 
	
	}
}