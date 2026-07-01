#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/Int_t0/int_t0.c"
short conta = 0;

void interrupt()
{
#line 6 "D:/Curso MikroC Novo/ACEPIC PRO/Int_t0/int_t0.c"
if (INTCON.T0IF == 1)
 {
 INTCON.T0IF = 0;
 TMR0 = 61;
 if (conta >= 20)
 {
#line 13 "D:/Curso MikroC Novo/ACEPIC PRO/Int_t0/int_t0.c"
 PORTD.F1 = ~PORTD.F1;
 conta = 0;
 }
#line 17 "D:/Curso MikroC Novo/ACEPIC PRO/Int_t0/int_t0.c"
 conta++;
 }
}

void main()
{
TRISD = 0b00000000;
PORTD = 0b00000000;
#line 34 "D:/Curso MikroC Novo/ACEPIC PRO/Int_t0/int_t0.c"
OPTION_REG = 0X87;
#line 39 "D:/Curso MikroC Novo/ACEPIC PRO/Int_t0/int_t0.c"
INTCON = 0b10100000;

TMR0 = 61;

while(1)
 {
#line 46 "D:/Curso MikroC Novo/ACEPIC PRO/Int_t0/int_t0.c"
 PORTD.F0 = ~PORTD.F0;
 delay_ms(1000);
 }
}
