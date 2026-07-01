#line 1 "G:/Curso MikroC/ACEPIC 40/Timer0_1s/Timer0_1s.c"
void main()
{
short conta = 0;

TRISD = 0;
PORTD = 0;
#line 16 "G:/Curso MikroC/ACEPIC 40/Timer0_1s/Timer0_1s.c"
OPTION_REG = 0X87;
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
