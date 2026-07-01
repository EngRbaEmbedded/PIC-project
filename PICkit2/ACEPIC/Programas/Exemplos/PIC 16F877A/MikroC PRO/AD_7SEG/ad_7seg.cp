#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/AD_7SEG/ad_7seg.c"
unsigned short v, por1, por2, por3, por4;
unsigned int ad,adc;
#line 6 "D:/Curso MikroC Novo/ACEPIC PRO/AD_7SEG/ad_7seg.c"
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
 v++;
 if (v > 4) v = 1;

 switch (v) {
 case 1: PORTD = por1;
 PORTA = 0x04;
 break;
 case 2: PORTD = por2;
 PORTA = 0x08;
 break;
 case 3: PORTD = por3;
 PORTA = 0x10;
 break;
 case 4: PORTD = por4;
 PORTA = 0x20;
 break;
 }
 TMR0 = 100;
 INTCON = 0x20;
}



void main()
{
 v = 0;

 ADCON1 = 0X0E;

 OPTION_REG = 0x84;
 PORTA = 0;
 TRISA = 1;
 PORTD = 0;
 TRISD = 0;
 TMR0 = 100;

 INTCON = 0xA0;

 while(1)
 {
 ad = adc_read(0);

 adc = ad/1000;
#line 66 "D:/Curso MikroC Novo/ACEPIC PRO/AD_7SEG/ad_7seg.c"
 por1 = digito[adc];
#line 69 "D:/Curso MikroC Novo/ACEPIC PRO/AD_7SEG/ad_7seg.c"
 adc = (ad/100) % 10;
#line 71 "D:/Curso MikroC Novo/ACEPIC PRO/AD_7SEG/ad_7seg.c"
 por2 = digito[adc];
#line 74 "D:/Curso MikroC Novo/ACEPIC PRO/AD_7SEG/ad_7seg.c"
 adc = (ad/10) % 10;
#line 76 "D:/Curso MikroC Novo/ACEPIC PRO/AD_7SEG/ad_7seg.c"
 por3 = digito[adc];
#line 78 "D:/Curso MikroC Novo/ACEPIC PRO/AD_7SEG/ad_7seg.c"
 adc = ad % 10;
#line 80 "D:/Curso MikroC Novo/ACEPIC PRO/AD_7SEG/ad_7seg.c"
 por4 = digito[adc];

 delay_ms(1000);
 }
}
