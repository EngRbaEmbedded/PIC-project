unsigned char *txt;              //Declara o ponteiro *txt

void main()
{
// Inicializa USART (8 bits, baud rate 9600, sem paridade..)
Usart_Init(9600);

while(1)
    {
    txt = "MICROCONTROLADOR";   //posiciona em txt a string a ser enviada pela serial
    do
      {
      Usart_Write(*txt);        //envia um caracter pela serial
      *txt++;                   //incrementa o ponteiro
      delay_ms(100);            //atraso de 100ms
      } while (*txt != '\0');   //Verifica a finalização do ponteiro
    delay_ms(2000);
    Usart_Write(0x0D);          //Envia o comando 'enter' pela serial
    }
}
