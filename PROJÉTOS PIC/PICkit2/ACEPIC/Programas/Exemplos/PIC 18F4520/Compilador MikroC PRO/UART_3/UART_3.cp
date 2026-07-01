#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART_3/UART_3.c"
char rec[4];
short i;

void trata_serial()
{
#line 8 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART_3/UART_3.c"
if ((rec[0] == 'L') && (rec[1] == 'D') && (rec[2] == '1'))

 RD0_bit = 1;
#line 14 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART_3/UART_3.c"
if ((rec[0] == 'D') && (rec[1] == 'L') && (rec[2] == '1'))

 RD0_bit = 0;
}

void main()
{
TRISD = 0x00;
PORTD = 0x00;

UART1_Init(19200);

I = 0;

while(1) {
 if (UART1_Data_Ready())
 {
#line 32 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART_3/UART_3.c"
 rec[i] = UART1_Read();
 i++;
#line 36 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART_3/UART_3.c"
 if (rec[i-1] == 0x0D)
 {
 trata_serial();
#line 40 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART_3/UART_3.c"
 i = 0;
 }
 }
 }
}
