#line 1 "G:/Curso MikroC Novo/ACEPIC PRO/LEDS/pisca_leds.c"
void main()
{
TRISD = 0b00000000;
PORTD = 0b00000000;

while(1)
 {
 PORTD = ~PORTD;
 delay_ms(1000);
 }
}
