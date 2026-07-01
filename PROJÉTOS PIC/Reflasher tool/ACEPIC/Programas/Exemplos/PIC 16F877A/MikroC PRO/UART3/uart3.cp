#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/UART3/uart3.c"
void main()
{

UART1_Init(9600);
Delay_ms(100);

 while (1) {
 UART1_Write_Text("ACEPIC");
 delay_ms(1000);
 }
}
