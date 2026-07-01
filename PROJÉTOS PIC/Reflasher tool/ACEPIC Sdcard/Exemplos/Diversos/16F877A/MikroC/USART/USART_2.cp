#line 1 "G:/Curso MikroC/ACEPIC 40/USART/USART_2.c"
unsigned short i;

void main() {

TRISD = 0x00;
PORTD = 0x00;


Usart_Init(9600);

do {
 if (Usart_Data_Ready()) {
 i = Usart_Read();
 Usart_Write(i);
 if (i=='a') PORTD.F0 = 1;
 if (i=='b') PORTD.F0 = 0;
 }
 } while (1);
}
