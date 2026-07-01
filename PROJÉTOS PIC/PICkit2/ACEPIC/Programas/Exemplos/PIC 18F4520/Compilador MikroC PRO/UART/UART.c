void main() {

TRISB0_bit = 1;                         //Faz o bit b0 como entrada e o restante como saída


UART1_INIT(19200);                             /*Inicializa a USART com um baudrate de 9600, 8 bits de
                                              ...dados e sem paridade*/

while (1)                                     //Loop principal
      {
      if (Button(&PORTB, 0, 150, 0))         /*Se o botão conectado ao pino B0
                                             ...for pressionado*/
            UART1_Write('A');                //Envia o caracter "A" pela serial.
      }
}