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

unsigned short i; 	//Variável para armazenar o conteúdo vindo da serial
 void main()
 {
 ADCON1 = 0XFF;         //Desliga todos os conversores AD
 
 UART1_Init(9600);  	//Inicializa a serial com 9600 bps de baudrate

 Lcd_Init();          	//Inicializa e configura o LCD

 Lcd_Cmd(_LCD_CURSOR_OFF);           	//Desliga o cursor do LCD

 Lcd_Out(1,2,"Leitura EEPROM");         //Escreve na primeira linha do LCD

 while(1)
   {
    if (UART1_Data_Ready())  	//Se existir um caractere no buffer da serial
       {
       i = UART1_Read();     	//Faz a leitura do buffer e armazena na variável i
       UART1_Write(i);       	//Escreve o conteúdo da variável i na Serial
       EEPROM_Write(0X10,i); 	//Escreve o conteúdo da variável i na EEPROM
       }

    if (button(&PORTB,0,100,0)) 	//Se o botão no pino 0 da porta B for acionado
       {
       LCD_Out(2,1,"Endereco 0x10:"); 	//Escreve a frase na liha 2 do LCD
       LCD_Chr(2,16, EEPROM_Read(0x10));/*Faz a leitura no endereço 0x10
                                        ...da EEPROM do PIC e escreve
                                        ...o conteúdo na linha 2,
                                        ...posição 16 do LCD*/
       }
   }
}
