void main()
{
OPTION_REG.F7 = 0; //Habilita resistores de PULL UP na porta B
ADCON1 = 7;   //Desliga todos os conversores AD

TRISB = 0x0F;      //Configura 4 bits menos significativos como entrada
                   //... e os 4 bits mais significativos como saída
PORTB = 0x00;


Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);  /* Initializa e configura
                                                   os pinos de dados e controle
                                                   do microcontrolador para o LCD */
Lcd8_Cmd(Lcd_Clear);       //Limpa o LCD
Lcd8_Cmd(Lcd_CURSOR_OFF);  //Desliga o cursor do LCD

Lcd8_Out(1,2,"Leitura EEPROM");  //Escreve na primeira linha do LCD

EEPROM_Write(0x10,'A');          //Escreve o caracter 'A' no endereço 0x10 da EEPROM


while(1) {
          if (button(&PORTB,0,100,0))  //Se o botão no pino 0 da porta D for acionado
             {
             LCD8_Out(2,1,"Endereco 0x10:"); //Escreve a frase na liha 2 do LCD
             Lcd8_Chr(2,16, EEPROM_Read(0x10)); /*Faz a leitura no endereço 0x10
                                                ...da EEPROM do PIC e escreve
                                                ...o conteúdo na linha 2,
                                                ...posição 16 do LCD*/
            }
         }
}
