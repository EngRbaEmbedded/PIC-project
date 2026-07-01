#line 1 "E:/Curso MikroC Novo/ACEPIC PRO/PWM1/pwm1.c"
void main()
{
unsigned i;

i = 0;

Pwm1_Init(5000);
Pwm1_Start();

 while(1)
 {
 Pwm1_Set_Duty(i);
 i++;
 if (i>=255) i = 0;
 delay_ms(50);
 }
}
