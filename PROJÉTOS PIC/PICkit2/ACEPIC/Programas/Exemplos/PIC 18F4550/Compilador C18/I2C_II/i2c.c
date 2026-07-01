#include <p18F4550.h>
#include <delays.h>				//Inclui biblioteca de funções de delay
#include <i2c.h>					//Inclui biblioteca de funções I2C
#include <usart.h>				//Inclui biblioteca de funções USART
#include <stdio.h>				//Inclui biblioteca de funções de I/O (printf)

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

char dado_recebido[40];			//Matriz para dados recebidos da serial e I2C
char x=0;						//Variável de controle 
char i;						//Variável de controle

void trata_serial(void);			//Protótipo da função trata_serial;

#pragma code int_h = 0x000008	//vetor de interrupção de alta prioridade
#pragma interrupt INT_REC 		/*define a função INT_REC como rotina de 
                                             ....tratamento da interrupção por recepção
								.... na USART*/
void INT_REC(void)				//função INT_TEXT0
{
   trata_serial();					//inverte o estado da PORTA D
   PIR1bits.RCIF = 0;				//Limpa o flag de interrupção externa	
}


void Write_Ext_Eeprom(unsigned char end, unsigned char s_dado)
{
IdleI2C();					//Aguarda o barramento estar disponível 
StartI2C();					//Gera uma condição de START no barramento
while(SSPCON2bits.SEN);	//Aguarda o término da condição de START	
IdleI2C();					//Aguarda o barramento estar disponível 		

WriteI2C(0xA0);				//Envia o endereço da memória com informação de escrita 
IdleI2C();					//Aguarda o barramento estar disponível 
WriteI2C(end);				//Envia o endereço de escrita na memória
IdleI2C();					//Aguarda o barramento estar disponível 
WriteI2C(s_dado);			//Envia o dado a ser escrito

IdleI2C();					//Aguarda o barramento estar disponível 
StopI2C();					//Gera uma condição de STOP no barramento
while(SSPCON2bits.PEN);	//Aguarda o término da condição de STOP

Delay10KTCYx(1); 			//Gera um atraso de 5ms
}

unsigned char Read_Ext_Eeprom(unsigned char end)
{
unsigned char dado;

IdleI2C();					//Aguarda o barramento estar disponível 
StartI2C();					//Gera uma condição de START no barramento
while(SSPCON2bits.SEN);	//Aguarda o término da condição de START	
IdleI2C();					//Aguarda o barramento estar disponível 		

WriteI2C(0xA0);				//Envia o endereço da memória com informação de escrita 
IdleI2C();					//Aguarda o barramento estar disponível 
WriteI2C(end);				//Envia o endereço de escrita na memória
IdleI2C();					//Aguarda o barramento estar disponível 

RestartI2C();				//Envia uma condição de RESTART no barramento
while(SSPCON2bits.RSEN);	//Aguarda o término da condição de RESTART
IdleI2C();					//Aguarda o barramento estar disponível 
WriteI2C(0xA1);				//Envia o endereço da memória com informação de leitura 
IdleI2C();					//Aguarda o barramento estar disponível 
dado = getcI2C();			//Faz a leitura e armazena na variável dado
IdleI2C();					//Aguarda o barramento estar disponível 

StopI2C();					//Gera uma condição de STOP no barramento
while(SSPCON2bits.PEN);	//Aguarda o término da condição de STOP

return dado;				//Retorna o valor da variável dado
}

void trata_serial(void)		//Função de tratamento da serial
{	
//Recebe um caractere da serial e armazena num índice da matriz dado_recebido
dado_recebido[x] = getcUSART();	
if (dado_recebido[x] != 0x0D)		//Se o dado recebido for diferente de <enter>
  	x++;							//incrementa a variável x (índice da matriz)
else								//Senão
     {
	//Limpa a memória nos endereços 0 a 40
	for (i=0;i<40;i++) Write_Ext_Eeprom(i,0xFF);
	//Escreve o conteúdo de dado_recebido na memória à partir do endereço 0
	for(i=0;i<=x;i++) 
		{
		Write_Ext_Eeprom(i,dado_recebido[i]);
		}
	//Limpa a matriz para não mostrar caracteres diferentes na impressão 
	for (i=0;i<40;i++) dado_recebido[i] = '\0';
      printf("Memoria gravada\r\n");	//Envia a mensagem para serial
	x=0;							//Zera a variável x
	}
}

void main()
{
TRISBbits.TRISB0 = 1;			//Direciona o pino 0 da porta B como entrada

OpenUSART(USART_TX_INT_OFF //desabilita interrupção de transmissão
         & USART_RX_INT_ON   	//habilita interrupção de recepção
         & USART_ASYNCH_MODE   //modo assíncrono
         & USART_EIGHT_BIT      	//transmissão e recepção em 8 bits
         & USART_BRGH_HIGH,   	//Baud Rate em alta velocidade
         25);               			//SPBRG p/ 19200 bps

OpenI2C(MASTER, SLEW_OFF);	//Inicializa I2C
SSPADD = 19;					//Taxa de comunicação de 100KHz

//Limpa a matriz para não mostrar caracteres diferentes na impressão 
for (i=0;i<40;i++) dado_recebido[i] = '\0';

printf("Memoria EEPROM - Comunicacao I2C\r\n");

INTCON = 0b11000000;			//Habilita interrupção global e de periféricos

while(1)
	{
	if (!PORTBbits.RB0)			//Se botão B0 for pressionado
	   {	
		do
		{
		//Lê os dados da memória à partir do endereço 0
		dado_recebido[x] = Read_Ext_Eeprom(x); 			
		x++;						
		} while (dado_recebido[x-1] != 0x0D);// até que o valor lido seja <enter>
           
		putsUSART(dado_recebido);	//Imprime o conteúdo da memória na serial
		printf("\r\n");
		x=0;
      	Delay10KTCYx(100);   	//Gera um delay de 500ms
				
	  }
	}

}

