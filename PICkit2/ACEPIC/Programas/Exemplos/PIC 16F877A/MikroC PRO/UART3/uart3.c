void main()
{
// Inicializa USART (8 bits, baud rate 9600, sem paridade..
UART1_Init(9600);
Delay_ms(100);      //Atraso de 100ms para estabilizar a USART

 while (1) {
            UART1_Write_Text("ACEPIC");  //Envia a string ACEPIC para a serial
            delay_ms(1000);              //Atraso de 1 segundo
           }
}
