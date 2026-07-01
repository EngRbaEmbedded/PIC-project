#line 1 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
short conta = 0;
short conta1 = 0;

void interrupt()
{
#line 7 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
if (INTCON.T0IF == 1)
 {
 INTCON.T0IF = 0;
 TMR0 = 61;
 if (conta >= 20)
 {
#line 14 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
 PORTD.F0 = ~PORTD.F0;
 conta = 0;
 }
#line 18 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
 conta++;
 }
#line 22 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
if (PIR1.TMR1IE == 1)
 {
 PIR1.TMR1IE = 0;
 TMR1L = 0xDC;
 TMR1H = 0x0B;
 if (conta1 >= 4)
 {
 PORTD.F6 = ~PORTD.F6;
#line 31 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
 PORTD.F7 = ~PORTD.F7;
 conta1 = 0;
 }
#line 35 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
 conta1++;
 }
}


void main()
{
TRISD = 0;
PORTD = 0;
#line 53 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
OPTION_REG = 0X87;

TMR0 = 61;

TMR1L = 0xDC;
TMR1H = 0x0B;
#line 66 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
T1CON = 0b00110001;
#line 71 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
INTCON = 0b11100000;

PIE1.TMR1IF = 1;


while(1)
 {
#line 83 "C:/ACEPIC/Curso MikroC/ACEPIC 40/INT_T1/Int_T1.c"
 }

}
