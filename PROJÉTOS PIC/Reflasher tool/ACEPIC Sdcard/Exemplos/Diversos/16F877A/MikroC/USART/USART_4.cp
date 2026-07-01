#line 1 "G:/Curso MikroC/ACEPIC 40/USART/USART_4.c"
char rec[4];
short i;

void trata_serial()
{
#line 8 "G:/Curso MikroC/ACEPIC 40/USART/USART_4.c"
if ((rec[0] == 'L') && (rec[1] == 'D') && (rec[2] == '1'))

 PORTD.F0 = 1;
#line 14 "G:/Curso MikroC/ACEPIC 40/USART/USART_4.c"
if ((rec[0] == 'D') && (rec[1] == 'L') && (rec[2] == '1'))

 PORTD.F0 = 0;
}

void main()
{
TRISD = 0x00;
PORTD = 0x00;


Usart_Init(9600);

i=0;

while(1) {
 if (Usart_Data_Ready())
 {
#line 33 "G:/Curso MikroC/ACEPIC 40/USART/USART_4.c"
 rec[i] = Usart_Read();
 i++;
#line 37 "G:/Curso MikroC/ACEPIC 40/USART/USART_4.c"
 if (rec[i-1] == 0x0D)
 {
 trata_serial();
#line 41 "G:/Curso MikroC/ACEPIC 40/USART/USART_4.c"
 i=0;
 }
 }
 }
}
