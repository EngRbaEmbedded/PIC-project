#include <p18F4550.h>
#include <delays.h>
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

unsigned char write_EEPROM(unsigned char endereco, unsigned char dado)
{
EEADR  = endereco; 		//endereço da memória EEPROM.
	
EEDATA = dado; 		//dado a ser escrito
	
EECON1bits.EEPGD = 0;	//Seleciona a memória EEPROM.
EECON1bits.CFGS = 0;    	//Acesso a memória EEPROM.
EECON1bits.WREN = 1;   	//Habilita a escrita na memória.
//INTCONbits.GIE = 0;	    	//Desabilita as interrupções.
EECON2 = 0x55;	   	//Coloca o valor 0x55 no registrador EECON2.
EECON2 = 0xAA;    	    	//Coloca o valor 0xAA no registrador EECON2.
EECON1bits.WR = 1;	    	//Inicia o ciclo de escrita na memória EEPROM.

while(EECON1bits.WR); //Aguarda a finalização da operação de escrita.

//INTCONbits.GIE = 1;	 //Habilita as interrupções.
EECON1bits.WREN = 0; //Desabilita a escrita na memória.
	
}


unsigned char read_EEPROM( unsigned char endereco )
{
EEADR = endereco;		//endereço da memória EEPROM.
EECON1bits.EEPGD = 0;	//Seleciona a memória EEPROM.
EECON1bits.CFGS = 0;		//Acesso à memória EEPROM.
EECON1bits.RD = 1;   		//Inicia o ciclo de leitura da memória EEPROM.
return EEDATA;    	    	//Retorna o conteúdo da memória EEPROM.
}

void main()
{
TRISBbits.TRISB0 = 1;				//Bit 0 da porta B como entrada

OpenUSART(USART_TX_INT_OFF		//desabilita interrupção de transmissão
	          & USART_RX_INT_OFF		//desabilita interrupção de recepção
	          & USART_ASYNCH_MODE	//modo assíncrono
	          & USART_EIGHT_BIT		//transmissão e recepção em 8 bits
	          & USART_BRGH_HIGH,		//Baud Rate em alta velocidade
	          25);				//SPBRG p/ 19200 bps

write_EEPROM(0X0A,'C');		//Escreve o caractere ‘C’ no endereço 0x0A

while(1)
{
if (!PORTBbits.RB0)		//Se o botão RB0 for pressionado
             	   {
	   //Escreve a mensagem na USART
	   printf("Dado escrito no endereco 0x0A da EEPROM interna.\r\n");
	   //Escreve a mensagem e o caractere lido no endereço 0x0A da EEPROM
	   printf("Leitura = %c.\r\n",read_EEPROM(0x0A));	
	   Delay10KTCYx(100);   	//Gera um delay de 500ms	
	   } 	
	 }
}
