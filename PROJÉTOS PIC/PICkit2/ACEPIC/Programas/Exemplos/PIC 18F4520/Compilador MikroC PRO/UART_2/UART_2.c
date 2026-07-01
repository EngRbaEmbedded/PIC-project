unsigned short i;		 //Variável para armazenamento do valor recebido pela serial

void main() {

TRISD = 0x00;                    //Direciona toda a porta D como saída
PORTD = 0x00;                    //Limpa a porta D

// Inicializa USART (8 bits, baud rate 19200, sem paridade..)
UART1_Init(19200);
UART1_Write_Text("Iniciando...\r\n");  //Escreve o texto e muda para a próxima linha

do {
    if (UART1_Data_Ready())     	// Se algum dado for recebido
           {
           i = UART1_Read();            // Lê o dado recebido
      	   UART1_Write(i);             	// Envia o dado pela serial novamente
      	   if (i=='a') RD0_bit = 1;    	//Se o caracter for 'a', acende o LED 1
      	   if (i=='b') RD0_bit = 0;    	//Se o caracter for 'b', apaga o LED 1
           }
     } while (1);
}
