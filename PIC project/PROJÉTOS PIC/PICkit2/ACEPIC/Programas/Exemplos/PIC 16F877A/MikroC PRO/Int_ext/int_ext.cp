#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/Int_ext/int_ext.c"
void interrupt()
{
if (INTCON.INTF == 1)
 {
 INTCON.INTF = 0;
 PORTD.F0 = ~PORTD.F0;
 }
}

void main()
{
INTCON.F7 = 1;
INTCON.F4 = 1;

TRISB.F0 = 1;
TRISD = 0b00000000;

PORTD = 0b00000000;

while(1)
 {
 }
}
