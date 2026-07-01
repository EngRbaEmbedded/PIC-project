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

void main()
{
TRISD = 0b00000000;            	//Direciona todos os bits da porta D como saída

while(1)
         {
          PORTD = 0b11111111;  	//Faz todos os pinos da porta D igual a 1, acendendo os leds
          Delay10KTCYx(100);   	//Gera um delay de 500ms 
          PORTD = 0b00000000;  	//Faz todos os pinos da porta D igual a 0, apagando os leds 
          Delay10KTCYx(100);   	//Gera um delay de 500ms
         }
}	