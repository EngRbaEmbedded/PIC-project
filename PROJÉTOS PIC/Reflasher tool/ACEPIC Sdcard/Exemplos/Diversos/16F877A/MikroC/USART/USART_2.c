unsigned short i; //Variável para armazenamento do valor recebido pela serial

void main() {

TRISD = 0x00;                     //Direciona toda a porta D como saída
PORTD = 0x00;                     //Limpa a porta D

// Inicializa USART (8 bits, baud rate 9600, sem paridade..)
Usart_Init(9600);

do {
    if (Usart_Data_Ready()) {      // Se algum dado for recebido
      i = Usart_Read();            // Lê o dado recebido
      Usart_Write(i);              // Envia o dado pela serial novamente
      if (i=='a') PORTD.F0 = 1;    //Se o caracter for 'a', acende o LED 1
      if (i=='b') PORTD.F0 = 0;    //Se o caracter for 'b', apaga o LED 1
    }
  } while (1);
}
