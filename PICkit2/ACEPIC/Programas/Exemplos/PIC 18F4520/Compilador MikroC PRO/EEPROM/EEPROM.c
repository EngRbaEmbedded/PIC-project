sbit LCD_RS at RE0_bit;                 //Pino RS conectado ao pino 0 da porta E
sbit LCD_EN at RE1_bit;                 //Pino EN conectado ao pino 1 da porta E
sbit LCD_D7 at RD7_bit;                 //Pino de dado 7 conectado ao pino 7 da porta D
sbit LCD_D6 at RD6_bit;                 //Pino de dado 6 conectado ao pino 6 da porta D
sbit LCD_D5 at RD5_bit;                 //Pino de dado 5 conectado ao pino 5 da porta D
sbit LCD_D4 at RD4_bit;                 //Pino de dado 4 conectado ao pino 4 da porta D

// Direcionamento dos pinos
sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D7_Direction at TRISD7_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D4_Direction at TRISD4_bit;

void main()
{
ADCON1 = 0XFF;   		//Desliga todos os conversores AD

TRISB0_bit = 1;      //Faz o bit b0 como entrada e o restante como saída
Lcd_Init();          //Inicializa e configura o LCD

Lcd_Cmd(_LCD_CURSOR_OFF);                  //Desliga o cursor do LCD

Lcd_Out(1,2,"Leitura EEPROM");  	//Escreve na primeira linha do LCD

EEPROM_Write(0x10,'A');          	//Escreve o caracter 'A' no endereço 0x10 da EEPROM


while(1) {
          if (button(&PORTB,0,100,0))  		//Se o botão no pino 0 da porta D for acionado..
             {
             Lcd_Out(2,1,"Endereco 0x10:"); 	//Escreve a frase na liha 2 do LCD
             Lcd_Chr(2,16, EEPROM_Read(0x10)); 	/*Faz a leitura no endereço 0x10 da EEPROM
 						...do PIC e escreve o conteúdo na linha 2,
                                                ...posição 16 do LCD*/
            }
         }
}
