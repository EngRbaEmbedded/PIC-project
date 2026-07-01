#line 1 "G:/ACEPIC/Curso MikroC Pro/Projetos MikroC/Button/Button.c"
void main() {
 TRISB0_bit = 1;
 TRISD = 0x00;
 PORTD = 0x00;

 while(1)
 {
 if (Button(&PORTB,0,150,0))
#line 10 "G:/ACEPIC/Curso MikroC Pro/Projetos MikroC/Button/Button.c"
 PORTD.F0 = ~PORTD.F0;
 }
 }
