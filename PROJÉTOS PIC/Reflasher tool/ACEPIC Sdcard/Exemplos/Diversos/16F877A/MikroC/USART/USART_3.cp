#line 1 "G:/Curso MikroC/ACEPIC 40/USART/USART_3.c"
unsigned char *txt;

void main()
{

Usart_Init(9600);

while(1)
 {
 txt = "MICROCONTROLADOR";
 do
 {
 Usart_Write(*txt);
 *txt++;
 delay_ms(100);
 } while (*txt != '\0');
 delay_ms(2000);
 Usart_Write(0x0D);
 }
}
