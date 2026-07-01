#line 1 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/Define/button_def.c"


 void main()
 {
 TRISB0_bit = 1;
 TRISD = 0x00;
 PORTD = 0x00;

 while(1)
 {
#line 12 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/Define/button_def.c"
 if (Button(&PORTB,0,150,0))
#line 14 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/Define/button_def.c"
  PORTD.F0  = ~ PORTD.F0 ;
 }
 }
