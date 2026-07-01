#line 1 "G:/Curso MikroC/ACEPIC 40/USART/USART_1.c"
void main() {

OPTION_REG.F7 = 0;
TRISB = 0x0F;
PORTB = 0x00;
#line 8 "G:/Curso MikroC/ACEPIC 40/USART/USART_1.c"
USART_INIT(9600);

while (1)
 {
#line 13 "G:/Curso MikroC/ACEPIC 40/USART/USART_1.c"
 if (Button(&PORTB, 0, 150, 0))
 Usart_Write('A');
 }
}
