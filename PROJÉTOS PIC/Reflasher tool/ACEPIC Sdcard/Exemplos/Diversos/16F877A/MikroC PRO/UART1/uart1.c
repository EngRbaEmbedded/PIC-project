void main() {
TRISB0_bit = 1;     //Faz os bits 0 da porta B como entrada


UART1_INIT(9600);   /*Inicializa a USART com um baudrate de 9600, 8 bits de
                    ...dados e sem paridade*/

while (1)           //Loop principal
      {
      if (Button(&PORTB, 0, 150, 0)) /*Se os botão conectado ao pino B0
                                     ...for pressionado*/
          Uart1_Write('A');        		//Envia o caracter "A" pela serial.
      }
}

