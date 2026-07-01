#line 1 "G:/Curso MikroC/ACEPIC 40/INT_EXT/INT_EXT.c"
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
OPTION_REG.F7 = 0;

TRISB = 0x0F;

TRISD = 0x00;

PORTB = 0x00;
PORTD = 0x00;

while(1)
 {
 }
}
