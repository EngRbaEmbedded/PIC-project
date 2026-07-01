#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/T0_Ext/T0_Ext.c"
void main()
{
TRISD = 0b00000000;
PORTD = 0b00000000;
#line 13 "D:/Curso MikroC Novo/ACEPIC PRO/T0_Ext/T0_Ext.c"
OPTION_REG = 0b10110000;
TMR0 = 250;

while(1)
 {
 if (INTCON.T0IF == 1)
 {
 INTCON.T0IF = 0;
 TMR0 = 250;
#line 23 "D:/Curso MikroC Novo/ACEPIC PRO/T0_Ext/T0_Ext.c"
 PORTD = ~PORTD;
 }
 }
}
