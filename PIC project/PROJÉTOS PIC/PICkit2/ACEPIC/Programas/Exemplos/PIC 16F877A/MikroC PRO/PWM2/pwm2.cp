#line 1 "E:/Curso MikroC Novo/ACEPIC PRO/PWM2/pwm2.c"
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

unsigned int ad;
char txt[7];

void main()
{
ADCON1 = 0x0E;
TRISA = 0xFF;

Pwm1_Init(10000);
Pwm1_Start();

Lcd_Init();
Lcd_Cmd(_LCD_CLEAR);
Lcd_Cmd(_LCD_CURSOR_OFF);

while(1) {
#line 32 "E:/Curso MikroC Novo/ACEPIC PRO/PWM2/pwm2.c"
 ad = ADC_Read(0);
 Pwm1_Set_Duty(ad/4);
#line 35 "E:/Curso MikroC Novo/ACEPIC PRO/PWM2/pwm2.c"
 ad = ((ad /4) * 100) / 255;
#line 37 "E:/Curso MikroC Novo/ACEPIC PRO/PWM2/pwm2.c"
 IntToStr(ad,txt);
 Lcd_Out(1, 1, "Duty = ");
 Lcd_Out(1, 7, txt);
 }
}
