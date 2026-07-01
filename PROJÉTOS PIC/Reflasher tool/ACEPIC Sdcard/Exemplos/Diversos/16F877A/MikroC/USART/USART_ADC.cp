#line 1 "G:/Curso MikroC/ACEPIC 40/USART/USART_ADC.c"
unsigned int ad,adc;

void main()
{
 ADCON1 = 0X0E;
#line 8 "G:/Curso MikroC/ACEPIC 40/USART/USART_ADC.c"
 Usart_Init(9600);

 while(1)
 {
 ad = adc_read(0);

 adc = ad/1000;
 Usart_Write(adc+0x30);
#line 19 "G:/Curso MikroC/ACEPIC 40/USART/USART_ADC.c"
 adc = (ad/100) % 10;
 Usart_Write(adc+0x30);
#line 24 "G:/Curso MikroC/ACEPIC 40/USART/USART_ADC.c"
 adc = (ad/10) % 10;
 Usart_Write(adc+0x30);
#line 28 "G:/Curso MikroC/ACEPIC 40/USART/USART_ADC.c"
 adc = ad % 10;
 Usart_Write(adc+0x30);

 Usart_Write(0x0D);

 delay_ms(1000);
 }
}
