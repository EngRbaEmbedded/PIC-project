#line 1 "F:/ACEPIC/Curso MikroC Pro/Projetos MikroC/AD_C2/AD_C2.c"
sbit LCD_RS at RE0_bit;
sbit LCD_EN at RE1_bit;
sbit LCD_D7 at RD7_bit;
sbit LCD_D6 at RD6_bit;
sbit LCD_D5 at RD5_bit;
sbit LCD_D4 at RD4_bit;


sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D7_Direction at TRISD7_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D4_Direction at TRISD4_bit;

long tensao;


void main()
{
unsigned long ad;
char txt[7];


TRISA.RA0 = 1;
ADCON1 = 0X0E;

Lcd_Init();
Lcd_Cmd(_LCD_CURSOR_OFF);

Lcd_Out(1, 5, "ACEPIC");
Lcd_Out(2, 2, "TEC. E TREIN.");

delay_ms(2000);

Lcd_cmd(_LCD_CLEAR);

while(1)
 {
 ad = Adc_Read(0);

 tensao = (ad * 5000) / 1023;

 WordToStr(tensao,txt);


 Lcd_Out(1,1,"AD = ");
 Lcd_Out(1,11,"mV");

 Lcd_Out(1,5,txt);

 delay_ms(500);
 }
}
