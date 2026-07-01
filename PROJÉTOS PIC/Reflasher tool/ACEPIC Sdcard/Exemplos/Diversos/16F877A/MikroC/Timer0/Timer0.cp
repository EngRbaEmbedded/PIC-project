#line 1 "G:/Curso MikroC/ACEPIC 40/Timer0/Timer0.c"
void main()
{
TRISD = 0;
PORTD = 0;
#line 14 "G:/Curso MikroC/ACEPIC 40/Timer0/Timer0.c"
OPTION_REG = 0X80;
TMR0 = 156;

while(1)
 {
 if (INTCON.T0IF == 1)
 {
 INTCON.T0IF = 0;
 TMR0 = 156;
 PORTD = ~PORTD;


 }
 }

}
