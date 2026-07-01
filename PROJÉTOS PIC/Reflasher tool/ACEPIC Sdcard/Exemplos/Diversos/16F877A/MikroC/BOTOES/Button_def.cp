#line 1 "G:/Curso MikroC/ACEPIC 40/BOTOES/Button_def.c"





void main()
{
OPTION_REG.F7 = 0;

TRISB = 0x0F;

TRISD = 0x00;
PORTB = 0x00;
PORTD = 0x00;

while(1)
 {
 if (Button(&PORTB,0,20,0))
 {
  PORTD.F0  = 1;
 }
 if (Button(&PORTB,1,20,0))
 {
  PORTD.F1  = 1;
 }
 if (Button(&PORTB,2,20,0))
 {
  PORTD.F2  = 1;
 }
 if (Button(&PORTB,3,20,0))
 {
  PORTD.F3  = 1;
 }
 }
}
