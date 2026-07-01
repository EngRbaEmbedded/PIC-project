#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/ADC_aq/ADC_aq.c"
sbit LCD_RS at RE0_bit;
sbit LCD_EN at RE1_bit;
sbit LCD_D4 at RD4_bit;
sbit LCD_D5 at RD5_bit;
sbit LCD_D6 at RD6_bit;
sbit LCD_D7 at RD7_bit;

sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D4_Direction at TRISD4_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D7_Direction at TRISD7_bit;

void main()
{
unsigned int ad0, ad1, ad3;
char txt[7];


ADCON1 = 0X04;
TRISA3_bit = 1;

TRISC1_bit = 0;
TRISC2_bit = 0;

Lcd_Init();

Lcd_Cmd(_LCD_CLEAR);
Lcd_Cmd(_LCD_CURSOR_OFF);
#line 33 "D:/Curso MikroC Novo/ACEPIC PRO/ADC_aq/ADC_aq.c"
LCD_Out(1,6,"ACEPIC");
#line 35 "D:/Curso MikroC Novo/ACEPIC PRO/ADC_aq/ADC_aq.c"
LCD_Out(2,2,"TEC. E TREIN.");
delay_ms(2000);

PORTC.F1 = 0;
PORTC.F2 = 1;

Lcd_Cmd(_LCD_CLEAR);

while(1)
 {
 ad3 = ADC_READ(3);

 if (ad3<=55)
 {
 PORTC.F2 = 0;
 PORTC.F1 = 1;
 }
 if (ad3>=80)
 {
 PORTC.F1 = 0;
 PORTC.F2 = 1;
 }
#line 59 "D:/Curso MikroC Novo/ACEPIC PRO/ADC_aq/ADC_aq.c"
 IntToStr(ad3,txt);
#line 62 "D:/Curso MikroC Novo/ACEPIC PRO/ADC_aq/ADC_aq.c"
 LCD_Out(1, 1, "A3 =");
 LCD_Out(1, 5, txt);

 delay_ms(500);

 }
}
