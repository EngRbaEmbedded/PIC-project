#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/Timer2_1s/timer2_1s.c"
void main()
{
short conta = 0;

TRISD = 0b00000000;
PORTD = 0b00000000;

TMR2 = 0;
PR2 = 195;
#line 15 "D:/Curso MikroC Novo/ACEPIC PRO/Timer2_1s/timer2_1s.c"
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
