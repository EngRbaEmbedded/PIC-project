#line 1 "D:/Curso MikroC/ACEPIC 40/Timer2_1s/Timer2_1S.c"
void main()
{
short conta = 0;

TRISD = 0;
PORTD = 0;

TMR2 = 0;
PR2 = 195;
#line 16 "D:/Curso MikroC/ACEPIC 40/Timer2_1s/Timer2_1S.c"
T2CON = 0b01111111;

while(1)
 {
 if (PIR1.TMR2IF == 1)
 {
 PIR1.TMR2IF = 0;
 TMR2 = 0;
 PR2 = 195;
 if (conta >= 40)
 {
 PORTD = ~PORTD;
 conta = 0;
 }
 conta++;
 }
 }
}
