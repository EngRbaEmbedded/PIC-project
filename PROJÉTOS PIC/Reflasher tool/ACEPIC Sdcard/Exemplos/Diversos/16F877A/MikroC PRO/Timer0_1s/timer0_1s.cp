#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/Timer0_1s/timer0_1s.c"
void main()
{
short conta = 0;

TRISD = 0b00000000;
PORTD = 0b00000000;
#line 16 "D:/Curso MikroC Novo/ACEPIC PRO/Timer0_1s/timer0_1s.c"
OPTION_REG = 0b10000111;
TMR0 = 61;

while(1)
 {
 if (INTCON.T0IF == 1)
 {
 INTCON.T0IF = 0;
 TMR0 = 61;
 if (conta >= 40)
 {
 PORTD = ~PORTD;
 conta = 0;
 }
 conta++;
 }
 }
}
