#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/PWM/PWM.c"
void main()
{
unsigned i;

i = 0;

PWM1_Init(1000);
PWM1_Start();

 while(1)
 {
 PWM1_Set_Duty(i);
 i++;
 if (i>=255) i = 0;
 delay_ms(50);
 }
}
