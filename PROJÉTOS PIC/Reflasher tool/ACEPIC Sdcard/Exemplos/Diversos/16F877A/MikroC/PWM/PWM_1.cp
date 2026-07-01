#line 1 "G:/Curso MikroC/ACEPIC 40/PWM/PWM_1.c"
void main()
{
unsigned i;

i = 0;

Pwm_Init(5000);
Pwm_Start();

 while(1){
 Pwm_Change_Duty(i);
 i++;
 if (i>=255) i = 0;
 delay_ms(50);
 }
}
