#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/Timer1_1s/Timer1_1s.c"
void main()
{
short conta = 0;

TRISD = 0b00000000;
PORTD = 0b00000000;
#line 13 "D:/Curso MikroC Novo/ACEPIC PRO/Timer1_1s/Timer1_1s.c"
TMR1L = 0xDC;
TMR1H = 0x0B;
#line 22 "D:/Curso MikroC Novo/ACEPIC PRO/Timer1_1s/Timer1_1s.c"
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
