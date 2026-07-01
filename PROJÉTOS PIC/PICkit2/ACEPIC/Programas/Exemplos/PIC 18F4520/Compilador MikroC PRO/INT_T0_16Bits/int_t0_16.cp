#line 1 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_16Bits/int_t0_16.c"
short conta_10 = 0;


void interrupt()
{
#line 7 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_16Bits/int_t0_16.c"
if (INTCON.TMR0IF == 1)
 {
 INTCON.TMR0IF = 0;
 TMR0H = 0x67;
 TMR0L = 0x6A;
#line 14 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_16Bits/int_t0_16.c"
 PORTD.RD0 = ~PORTD.RD0;
 PORTD.RD1 = ~PORTD.RD1;
 PORTD.RD2 = ~PORTD.RD2;
 PORTD.RD3 = ~PORTD.RD3;
#line 19 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_16Bits/int_t0_16.c"
 conta_10++;
 if (conta_10 >= 2)
 {
#line 24 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_16Bits/int_t0_16.c"
 PORTD.RD4 = ~PORTD.RD4;
 PORTD.RD5 = ~PORTD.RD5;
 PORTD.RD6 = ~PORTD.RD6;
 PORTD.RD7 = ~PORTD.RD7;
 conta_10 = 0;
 }
 }
}

void main()
{
TRISD = 0;
PORTD = 0;
#line 45 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_16Bits/int_t0_16.c"
T0CON = 0b10000111;
#line 50 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_16Bits/int_t0_16.c"
INTCON = 0b10100000;




TMR0H = 0x67;
TMR0L = 0x6A;

while(1)
 {

 }
}
