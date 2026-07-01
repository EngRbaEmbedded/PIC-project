#line 1 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T1_EXT/INT_T1_EXT.c"
void interrupt()
{
#line 4 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T1_EXT/INT_T1_EXT.c"
if (PIR1.TMR1IF == 1)
 {
 PIR1.TMR1IF = 0;
 TMR1L = 0XFA;
 TMR1H = 0XFF;

 PORTD = ~PORTD;
 }
}

void main()
{
TRISD = 0;
PORTD = 0;
#line 27 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T1_EXT/INT_T1_EXT.c"
T1CON = 0b00000111;
#line 32 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T1_EXT/INT_T1_EXT.c"
INTCON = 0b11000000;

PIE1.TMR1IE = 1;


TMR1L = 0XFA;
TMR1H = 0XFF;

while(1)
 {

 }
}
