#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/T1_Ext/T1_ext.c"
void main()
{
TRISD = 0b00000000;
PORTD = 0b00000000;
#line 11 "D:/Curso MikroC Novo/ACEPIC PRO/T1_Ext/T1_ext.c"
TMR1L = 0xFA;
TMR1H = 0xFF;
#line 20 "D:/Curso MikroC Novo/ACEPIC PRO/T1_Ext/T1_ext.c"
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
