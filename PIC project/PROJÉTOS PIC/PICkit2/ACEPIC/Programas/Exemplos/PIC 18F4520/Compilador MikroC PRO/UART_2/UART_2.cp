#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART_2/UART_2.c"
unsigned short i;

void main() {

TRISD = 0x00;
PORTD = 0x00;


UART1_Init(19200);
UART1_Write_Text("Iniciando...\r\n");

do {
 if (UART1_Data_Ready())
 {
 i = UART1_Read();
 UART1_Write(i);
 if (i=='a') RD0_bit = 1;
 if (i=='b') RD0_bit = 0;
 }
 } while (1);
}
