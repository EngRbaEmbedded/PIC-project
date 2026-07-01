#line 1 "E:/Curso MikroC Novo/ACEPIC PRO/I2C/i2c.c"
void main()
{
 PORTD = 0;
 TRISD = 0;

 I2C1_Init(100000);
 I2C1_Start();
 I2C1_Wr(0xA0);
 I2C1_Wr(2);
 I2C1_Wr(0xAA);
 I2C1_Stop();

 Delay_ms(100);

 I2C1_Start();
 I2C1_Wr(0xA0);
 I2C1_Wr(2);
 I2C1_Repeated_Start();
 I2C1_Wr(0xA1);
#line 21 "E:/Curso MikroC Novo/ACEPIC PRO/I2C/i2c.c"
 PORTD = I2C1_Rd(0u);
 I2C1_Stop();

while(1);
}
