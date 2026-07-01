#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/PWM_2/PWM_2.c"
unsigned int ad;
char txt[7];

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

void main()
{
ADCON1 = 0x0E;
TRISA0_Bit = 1;

PWM1_Init(1000);
PWM1_Start();

Lcd_Init();
Lcd_Cmd(_LCD_CURSOR_OFF);
Lcd_Out(1, 1, "Duty = ");
Lcd_Chr(1, 12, 0x25);

while(1) {
#line 34 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/PWM_2/PWM_2.c"
 ad = ADC_Read(0);
 PWM1_Set_Duty(ad/4);
#line 37 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/PWM_2/PWM_2.c"
 ad = ((ad /4) * 100) / 255;
#line 39 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/PWM_2/PWM_2.c"
 IntToStr(ad,txt);

 Lcd_Chr(1,8,txt[3]);
 Lcd_Chr(1,9,txt[4]);
 Lcd_Chr(1,10,txt[5]);

 }
}
