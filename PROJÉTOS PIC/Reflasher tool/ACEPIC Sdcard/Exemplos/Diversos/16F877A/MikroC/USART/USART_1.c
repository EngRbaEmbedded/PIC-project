void main() {

OPTION_REG.F7 = 0;    //Habilita os resistores de Pull-up
TRISB = 0x0F;         //Faz os bits b0 à b3 como entrada e o restante como saída
PORTB = 0x00;         //Limpa porta B

USART_INIT(9600);     /*Inicializa a USART com um baudrate de 9600, 8 bits de
                      ...dados e sem paridade*/

while (1)             //Loop principal
      {
      if (Button(&PORTB, 0, 150, 0)) /*Se qualquer dos botões conectados ao pino B0
                                     ...for pressionado*/
            Usart_Write('A');        //Envia o caracter "A" pela serial.
      }
}
