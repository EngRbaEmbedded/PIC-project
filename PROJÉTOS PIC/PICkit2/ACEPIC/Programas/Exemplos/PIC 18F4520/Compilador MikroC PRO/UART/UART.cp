#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART/UART.c"
void main() {

TRISB0_bit = 1;
#line 7 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART/UART.c"
UART1_INIT(19200);

while (1)
 {
#line 12 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/UART/UART.c"
 if (Button(&PORTB, 0, 150, 0))
 UART1_Write('A');
 }
}
