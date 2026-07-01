#line 1 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T3/INT_T3.c"
short conta = 0;

 void interrupt()
 {
#line 6 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T3/INT_T3.c"
 if (PIR2.TMR3IF == 1)
 {
 PIR2.TMR3IF = 0;
 TMR3L = 0XDC;
 TMR3H = 0X0B;
 conta++;
 if (conta >= 4)
 {
 PORTD = ~PORTD;
 conta = 0;
 }
 }
 }

 void main()
 {
 TRISD = 0;
 PORTD = 0;
#line 33 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T3/INT_T3.c"
 T3CON = 0b00110101;
#line 38 "F:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/INT_T3/INT_T3.c"
 INTCON = 0b11000000;

 PIE2.TMR3IE = 1;


 TMR3L = 0XDC;
 TMR3H = 0X0B;

 while(1)
 {
 }
 }
