#line 1 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/Int_Ext/int_ext.c"
void interrupt()
{
if (INTCON.INT0IF == 1)
 {
 INTCON.INT0IF = 0;
 PORTD.RD0 = ~PORTD.RD0;
 }
}

void main()
{
INTCON.GIE = 1;
INTCON.INT0IE = 1;
INTCON2.INTEDG0 = 0;

TRISD = 0x00;
PORTD = 0x00;

while(1)
 {
 PORTD.RD7 = ~PORTD.RD7;
 delay_ms(1000);
 }
}
