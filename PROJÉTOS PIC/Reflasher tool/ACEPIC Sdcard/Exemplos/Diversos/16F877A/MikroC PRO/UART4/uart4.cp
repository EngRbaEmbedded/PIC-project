#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/UART4/uart4.c"
char rec[4];
short i;
short buff;

void trata_serial()
{
#line 9 "D:/Curso MikroC Novo/ACEPIC PRO/UART4/uart4.c"
if ((rec[0] == 'L') && (rec[1] == 'D') && (rec[2] == '1'))

 PORTD.F0 = 1;
#line 15 "D:/Curso MikroC Novo/ACEPIC PRO/UART4/uart4.c"
if ((rec[0] == 'D') && (rec[1] == 'L') && (rec[2] == '1'))

 PORTD.F0 = 0;
}

void main()
{
TRISD = 0x00;
PORTD = 0x00;

Uart1_Init(9600);
delay_ms(100);

i = 0;

while(1)
 {
 if (Uart1_Data_ready())
 {
 buff = Uart1_Read();
 UART1_Write(buff);
 rec[i] = buff;
 i++;

 if (buff==0x0d)
 {
 trata_serial();
 i=0;
 }
 }
 }
}
