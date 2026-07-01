#include <p18F4550.h>
#include <delays.h>
#include <i2c.h>
#include "lcd_4b.h"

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

void Write_Ext_Eeprom(unsigned char end, unsigned char dado)
{
IdleI2C();					//
StartI2C();
while(SSPCON2bits.SEN);
IdleI2C();

WriteI2C(0xA0);
IdleI2C();
WriteI2C(end);
IdleI2C();
WriteI2C(dado);
IdleI2C();
StopI2C();
while(SSPCON2bits.PEN);

Delay10KTCYx(2); //Delay 10ms
}

unsigned char Read_Ext_Eeprom(unsigned char end)
{
unsigned char dado;

IdleI2C();					//
StartI2C();
while(SSPCON2bits.SEN);
IdleI2C();
WriteI2C(0xA0);
IdleI2C();
WriteI2C(end);
IdleI2C();
RestartI2C();
while(SSPCON2bits.SEN);
IdleI2C();
WriteI2C(0xA1);
IdleI2C();
dado = getcI2C();
IdleI2C();
StopI2C();
while(SSPCON2bits.PEN);
return dado;
}


void main()
{
unsigned char teste;
OpenI2C(MASTER, SLEW_OFF);
SSPADD = 49;

ADCON1 = 0x0F;			//Desabilita todos os canais AD

lcd_inicio();				//desvia para a função lcd_inicio


Write_Ext_Eeprom(0,'A');
Write_Ext_Eeprom(1,'C');
Write_Ext_Eeprom(2,'E');
Write_Ext_Eeprom(3,'P');
Write_Ext_Eeprom(4,'I');
Write_Ext_Eeprom(5,'C');

lcd_escreve(" Memoria 24C04. ");

Delay10KTCYx(100); //Delay 500ms
Delay10KTCYx(100); //Delay 500ms
Delay10KTCYx(100); //Delay 500ms
Delay10KTCYx(100); //Delay 500ms

lcd_posicao(2,6);

lcd_envia_byte(1,Read_Ext_Eeprom(0));
lcd_envia_byte(1,Read_Ext_Eeprom(1));
lcd_envia_byte(1,Read_Ext_Eeprom(2));
lcd_envia_byte(1,Read_Ext_Eeprom(3));
lcd_envia_byte(1,Read_Ext_Eeprom(4));
lcd_envia_byte(1,Read_Ext_Eeprom(5));

while(1)
	{
	}

}

