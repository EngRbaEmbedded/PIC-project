#line 1 "F:/ACEPIC_PRO/Exemplos/PIC 16F877A/Exemplos MikroC/LEDS/Leds.c"
void main()
{
TRISD = 0;
PORTD = 0XFF;

while(1)
 {
 PORTD = ~PORTD;
 delay_ms(1000);
 }
}
