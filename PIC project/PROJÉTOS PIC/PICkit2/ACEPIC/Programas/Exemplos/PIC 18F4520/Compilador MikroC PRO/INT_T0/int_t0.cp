#line 1 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0/int_t0.c"
short conta_500 = 0, conta_1000 = 0;


void interrupt()
{
#line 7 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0/int_t0.c"
if (INTCON.TMR0IF == 1)
 {
 INTCON.TMR0IF = 0;
 TMR0L = 61;
 asm{nop};
 asm{nop};
 asm{nop};
 asm{nop};



 if (conta_500 >= 20)
 {
#line 21 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0/int_t0.c"
 PORTD.RD1 = ~PORTD.RD1;
 conta_500 = 0;
 conta_1000++;
 if (conta_1000 >= 2)
 {
#line 27 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0/int_t0.c"
 PORTD.RD0 = ~PORTD.RD0;
 conta_1000 = 0;
 }
 }
#line 32 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0/int_t0.c"
 conta_500++;
 }
}


void main()
{
TRISD = 0;
PORTD = 0;
#line 49 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0/int_t0.c"
T0CON = 0b11000111;
#line 54 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0/int_t0.c"
INTCON = 0b10100000;

TMR0L = 61;

while(1)
 {

 }
}
