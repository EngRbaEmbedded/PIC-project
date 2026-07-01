#line 1 "D:/Curso MikroC/ACEPIC 40/Timer1_1s/Timer1_1S.c"
void main()
{
short conta = 0;

TRISD = 0;
PORTD = 0;
#line 13 "D:/Curso MikroC/ACEPIC 40/Timer1_1s/Timer1_1S.c"
TMR1L = 0xDC;
TMR1H = 0x0B;
#line 22 "D:/Curso MikroC/ACEPIC 40/Timer1_1s/Timer1_1S.c"
T1CON = 0b00110001;

while(1)
 {
 if (PIR1.TMR1IF == 1)
 {
 PIR1.TMR1IF = 0;
 TMR1L = 0xDC;
 TMR1H = 0x0B;
 if (conta >= 4)
 {
 PORTD = ~PORTD;
 conta = 0;
 }
 conta++;
 }
 }
}
