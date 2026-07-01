#line 1 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T2/Int_T2.c"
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
short conta = 0;

TRISD = 0;
PORTD = 0;

TMR2 = 55;
PR2 = 200;
#line 34 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T2/Int_T2.c"
T2CON = 0b01111111;
INTCON = 0b11000000;
PIE1.TMR2IE = 1;

while(1);

}
