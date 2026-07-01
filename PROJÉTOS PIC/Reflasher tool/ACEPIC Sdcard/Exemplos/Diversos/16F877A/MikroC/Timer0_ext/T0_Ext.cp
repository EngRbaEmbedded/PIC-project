#line 1 "D:/Curso MikroC/ACEPIC 40/Timer0_ext/T0_Ext.c"
void main()
{
TRISD = 0;
PORTD = 0;
#line 13 "D:/Curso MikroC/ACEPIC 40/Timer0_ext/T0_Ext.c"
OPTION_REG = 0b10110000;
TMR0 = 250;

while(1)
 {
 if (INTCON.T0IF == 1)
 {
 INTCON.T0IF = 0;
 TMR0 = 250;
 PORTD = ~PORTD;


 }
 }
}
