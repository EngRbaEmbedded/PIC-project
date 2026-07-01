#line 1 "D:/ACEPIC PRO/Projetos/PIC 18F4520/ADC + 7Seg/ADC_7Seg.c"
unsigned short v, por1, por2, por3, por4;
unsigned int ad, adc;
char un[7];
unsigned cnt=0;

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
 TMR0L = 0;
 INTCON = 0x20;
}

void main()
{
 v = 0;

 ADCON1 = 0X0E;

 T0CON = 0B11000000;
 PORTA = 0;
 TRISA = 0B00000001;
 PORTD = 0;
 TRISD = 0;
 TMR0L = 0;
 INTCON = 0B10100000;

 ad = 0;

 ad = 510;

 adc = ((ad * 5) /1023) * 1000;

 while(1)
 {
 ad = adc_read(0);

 adc = ad/1000;
 por1 = digito[adc];
 adc = (ad/100) % 10;
 por2 = digito[adc];
 adc = (ad/10) % 10;
 por3 = digito[adc];
 adc = ad % 10;
 por4 = digito[adc];


 delay_ms(1000);
 }

}
