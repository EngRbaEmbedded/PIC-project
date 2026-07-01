unsigned short i;                 //Variável para armazenamento do valor recebido pela serial

void main() {

TRISD = 0x00;                             //Direciona toda a porta D como saída
PORTD = 0x00;                             //Limpa a porta D

// Inicializa USART (8 bits, baud rate 9600, sem paridade..)
Uart1_Init(9600);
delay_ms(100);
Uart1_Write('t');

do {
    if (Uart1_Data_Ready())                     // Se algum dado for recebido
           {
           i = Uart1_Read();                    // Lê o dado recebido
           Uart1_Write(Uart1_Read());                      // Envia o dado pela serial novamente
           if (i=='a') PORTD.F0 = 1;            //Se o caracter for 'a', acende o LED 1
           if (i=='b') PORTD.F0 = 0;            //Se o caracter for 'b', apaga o LED 1
           }
     } while (1);
}
