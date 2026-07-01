#line 1 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T2/INT_T2.c"
short conta = 0;

void interrupt()
{
#line 6 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T2/INT_T2.c"
if (PIR1.TMR2IF == 1)
 {
 PIR1.TMR2IF = 0;
 TMR2 = 0;
 conta++;
 if (conta>=40)
 {
 PORTD = ~PORTD;
 conta = 0;
 }
 }
}

void main()
{
TRISD = 0;
PORTD = 0;
#line 35 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T2/INT_T2.c"
T2CON = 0b01100111;
#line 40 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T2/INT_T2.c"
INTCON = 0b11000000;

PIE1.TMR2IE = 1;


TMR2 = 0;
PR2 = 240;

while(1)
 {

 }
}
