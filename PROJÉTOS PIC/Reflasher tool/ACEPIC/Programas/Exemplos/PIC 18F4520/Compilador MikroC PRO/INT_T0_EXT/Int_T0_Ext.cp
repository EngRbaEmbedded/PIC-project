#line 1 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_EXT/Int_T0_Ext.c"
void interrupt()
{
#line 4 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_EXT/Int_T0_Ext.c"
if (INTCON.TMR0IF == 1)
 {
 INTCON.TMR0IF = 0;
 TMR0L = 250;
 PORTD = ~PORTD;
 }
}

void main()
{
TRISD = 0;
PORTD = 0;
#line 24 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_EXT/Int_T0_Ext.c"
T0CON = 0b11110000;
#line 29 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T0_EXT/Int_T0_Ext.c"
INTCON = 0b10100000;

TMR0L = 250;

while(1)
 {

 }
}
