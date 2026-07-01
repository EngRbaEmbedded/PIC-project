unsigned short i; //Variável para armazenar o conteúdo vindo da serial

void main()
{
OPTION_REG.F7 = 0; //Habilita resistores de PULL UP na porta B
ADCON1 = 7;   //Desliga todos os conversores AD

TRISB = 0x0F;      //Configura 4 bits menos significativos como entrada
                   //... e os 4 bits mais significativos como saída
PORTB = 0x00;

Usart_Init(9600);  //Inicializa a serial com 9600 bps de baudrate

Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);  /* Initializa e configura
                                                   os pinos de dados e controle
                                                   do microcontrolador para o LCD */
Lcd8_Cmd(Lcd_Clear);       //Limpa o LCD
Lcd8_Cmd(Lcd_CURSOR_OFF);  //Desliga o cursor do LCD

Lcd8_Out(1,2,"Leitura EEPROM");  //Escreve na primeira linha do LCD

while(1) {
         if (Usart_Data_Ready())  //Se existir um caracter no buffer da serial
            {
            i = Usart_Read();     //Faz a leitura do buffer e armazena na variável i
            Usart_Write(i);       //Escreve o conteúdo da variável i na Serial
            EEPROM_Write(0X10,i); //Escreve o conteúdo da variável i na EEPROM
            }

         if (button(&PORTB,0,100,0)) //Se o botão no pino 0 da porta B for acionado
            {
            LCD8_Out(2,1,"Endereco 0x10:"); //Escreve a frase na liha 2 do LCD
            Lcd8_Chr(2,16, EEPROM_Read(0x10)); /*Faz a leitura no endereço 0x10
                                               ...da EEPROM do PIC e escreve
                                               ...o conteúdo na linha 2,
                                               ...posição 16 do LCD*/
            }
         }

}
