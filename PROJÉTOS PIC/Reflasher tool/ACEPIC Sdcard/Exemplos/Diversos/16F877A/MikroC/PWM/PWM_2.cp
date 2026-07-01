#line 1 "G:/Curso MikroC/ACEPIC 40/PWM/PWM_2.c"
unsigned int ad;
char txt[7];

void main()
{
ADCON1 = 0x0E;
TRISA = 0xFF;

Pwm_Init(10000);
Pwm_Start();

Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);
Lcd8_Cmd(LCD_CURSOR_OFF);

while(1) {
#line 17 "G:/Curso MikroC/ACEPIC 40/PWM/PWM_2.c"
 ad = ADC_Read(0);
 Pwm_Change_Duty(ad/4);
#line 20 "G:/Curso MikroC/ACEPIC 40/PWM/PWM_2.c"
 ad = ((ad /4) * 100) / 255;
#line 22 "G:/Curso MikroC/ACEPIC 40/PWM/PWM_2.c"
 IntToStr(ad,txt);
 Lcd8_Out(1, 1, "Duty = ");
 Lcd8_Out(1, 7, txt);
 }

}
