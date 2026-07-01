#line 1 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T1/INT_T1.c"
short conta = 0;


void interrupt()
{
#line 7 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T1/INT_T1.c"
if (PIR1.TMR1IF == 1)
 {
 PIR1.TMR1IF = 0;
 TMR1L = 0XDC;
 TMR1H = 0X0B;
 conta++;
 if (conta >= 4)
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
#line 34 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T1/INT_T1.c"
T1CON = 0b00110101;
#line 38 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T1/INT_T1.c"
INTCON = 0b11000000;

PIE1.TMR1IE = 1;

TMR1L = 0XDC;
TMR1H = 0X0B;

while(1);
}
