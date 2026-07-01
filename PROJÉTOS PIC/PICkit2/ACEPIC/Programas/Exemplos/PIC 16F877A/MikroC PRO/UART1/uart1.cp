#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/UART1/uart1.c"
void main() {

OPTION_REG.F7 = 0;
TRISB = 0x0F;
PORTB = 0x00;
#line 8 "D:/Curso MikroC Novo/ACEPIC PRO/UART1/uart1.c"
UART1_INIT(9600);

while (1)
 {
#line 13 "D:/Curso MikroC Novo/ACEPIC PRO/UART1/uart1.c"
 if (Button(&PORTB, 0, 150, 0))
 Uart1_Write('A');
 }
}
