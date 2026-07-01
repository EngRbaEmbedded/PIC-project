#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/UART2/uart2.c"
unsigned short i;

void main() {

TRISD = 0x00;
PORTD = 0x00;


Uart1_Init(9600);
delay_ms(100);
Uart1_Write('t');

do {
 if (Uart1_Data_Ready())
 {
 i = Uart1_Read();
 Uart1_Write(Uart1_Read());
 if (i=='a') PORTD.F0 = 1;
 if (i=='b') PORTD.F0 = 0;
 }
 } while (1);
}
