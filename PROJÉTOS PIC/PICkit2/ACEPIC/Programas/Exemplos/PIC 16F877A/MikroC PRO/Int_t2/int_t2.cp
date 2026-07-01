#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/Int_t2/int_t2.c"
short conta = 0;

void interrupt()
{
if (PIR1.TMR2IF == 1)
 {
 PIR1.TMR2IF = 0;
 TMR2 = 55;
 PR2 = 200;
 if (conta >= 40)
 {
 PORTD = ~PORTD;
 conta = 0;
 }
 conta++;
 }
}

void main()
{
TRISD = 0;
PORTD = 0;

TMR2 = 55;
PR2 = 200;
#line 31 "D:/Curso MikroC Novo/ACEPIC PRO/Int_t2/int_t2.c"
T2CON = 0b01111111;
INTCON = 0b11000000;
PIE1.TMR2IE = 1;

while(1);

}
