#line 1 "G:/Curso MikroC/ACEPIC 40/LEDS/Leds.c"
void main()
{
TRISD.F0 = 0;

while (1)
 {
 PORTD.F0 = 0;
 delay_ms(500);
 PORTD.F0 = 1;
 delay_ms(500);
 }
}
