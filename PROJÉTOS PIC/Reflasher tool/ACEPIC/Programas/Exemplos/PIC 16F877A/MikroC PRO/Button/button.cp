#line 1 "E:/Curso MikroC Novo/ACEPIC PRO/Button/button.c"
void main() {
 TRISB0_bit = 1;
 TRISD = 0x00;
 PORTD = 0x00;

 while(1)
 {
 if (Button(&PORTB,0,150,0))
#line 10 "E:/Curso MikroC Novo/ACEPIC PRO/Button/button.c"
 PORTD.F0 = ~PORTD.F0;
 }
 }
