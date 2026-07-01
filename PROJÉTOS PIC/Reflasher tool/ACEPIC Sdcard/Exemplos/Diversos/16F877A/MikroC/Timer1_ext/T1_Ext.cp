#line 1 "D:/Curso MikroC/ACEPIC 40/Timer1_ext/T1_Ext.c"
void main()
{
TRISD = 0;
PORTD = 0;
#line 11 "D:/Curso MikroC/ACEPIC 40/Timer1_ext/T1_Ext.c"
TMR1L = 0xFA;
TMR1H = 0xFF;
#line 20 "D:/Curso MikroC/ACEPIC 40/Timer1_ext/T1_Ext.c"
T1CON = 0b00000011;

while(1)
 {
 if (PIR1.TMR1IF == 1)
 {
 PIR1.TMR1IF = 0;
 TMR1L = 0xFA;
 TMR1H = 0xFF;
 PORTD = ~PORTD;
 }
 }
}
