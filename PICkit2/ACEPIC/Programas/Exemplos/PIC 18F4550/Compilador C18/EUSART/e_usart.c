#include <p18F4550.h>
#include <usart.h>
#include <stdio.h>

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

void main()
{
unsigned char dado_recebido[] = {"      "};	//Variável de armazenamento para recepção do dado
unsigned char n_dado;						//variável de controle para o tamanho do dado

OpenUSART(USART_TX_INT_OFF		//desabilita interrupção de transmissão
			& USART_RX_INT_OFF	//desabilita interrupção de recepção
			& USART_ASYNCH_MODE	//modo assíncrono
			& USART_EIGHT_BIT		//transmissão e recepção em 8 bits
			& USART_BRGH_HIGH,	//Baud Rate em alta velocidade
			25);					//SPBRG p/ 19200 bps


putcUSART('P');			//Envia o caractere P
while (BusyUSART());	//Aguarda o final da transmissão
putcUSART('I');			//Envia o caractere I
while (BusyUSART());	//Aguarda o final da transmissão
putcUSART('C');			//Envia o caractere C
while (BusyUSART());	//Aguarda o final da transmissão
printf("\r\nDigite 6 caracteres.\r\n"); //Envia a string

for (n_dado=0; n_dado<=5; n_dado++) //Laço for de 0 a <= 5
	{
	while(!DataRdyUSART());		//Aguarda a chegada de um caractere no buffer de recepção	
	dado_recebido[n_dado] = getcUSART();	//recebe o caractere e armazena no índice n_dado da 
											//matriz n_dado
	}
putsUSART(dado_recebido);		//Envia a string que acabou de chegar

while(1);						//Loop principal.
}

			