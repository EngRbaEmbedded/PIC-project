#line 1 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
unsigned short conta, D1, D2, D3, D4;
unsigned int ad,adc;
#line 6 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
int digito[10] =
 {0b00111111,
 0b00000110,
 0b01011011,
 0b01001111,
 0b01100110,
 0b01101101,
 0b01111101,
 0b00000111,
 0b01111111,
 0b01101111
 };


void interrupt()
{
 conta++;
 if (conta > 4) conta = 1;

 switch (conta) {
 case 1: PORTD = D1;
 PORTA = 0x00;
 PORTE = 0X01;
 break;
 case 2: PORTD = D2;
 PORTE = 0x02;
 break;
 case 3: PORTD = D3;
 PORTE = 0x04;
 break;
 case 4: PORTD = D4;
 PORTE = 0X00;
 PORTA = 0x20;
 break;
 }
 TMR0L = 100;
 INTCON.TMR0IF = 0;
}

void main()
{
 conta = 0;

 ADCON1 = 0X0E;

 PORTA = 0x00;
 TRISA = 0x01;
 PORTD = 0x00;
 TRISD = 0x00;
 TRISE = 0x00;
#line 63 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
 T0CON = 0b11000100;
#line 68 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
 INTCON = 0b10100000;

 TMR0L = 100;


 while(1)
 {
 ad = adc_read(0);

 adc = ad/1000;
#line 79 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
 D1 = digito[adc];
#line 82 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
 adc = (ad/100) % 10;
#line 84 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
 D2 = digito[adc];
#line 87 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
 adc = (ad/10) % 10;
#line 89 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
 D3 = digito[adc];
#line 91 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
 adc = ad % 10;
#line 93 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/D_7Seg/D_7Seg.c"
 D4 = digito[adc];

 delay_ms(1000);
 }
}
