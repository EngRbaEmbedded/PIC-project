#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/Timer 0/timer_0.c"
void main()
{
TRISD = 0;
PORTD = 0;
#line 14 "D:/Curso MikroC Novo/ACEPIC PRO/Timer 0/timer_0.c"
OPTION_REG = 0b10000000;
TMR0 = 156;

while(1)
 {
 if (INTCON.T0IF == 1)
 {
 INTCON.T0IF = 0;
 TMR0 = 156;
#line 24 "D:/Curso MikroC Novo/ACEPIC PRO/Timer 0/timer_0.c"
 PORTD = ~PORTD;
 }
 }
}
