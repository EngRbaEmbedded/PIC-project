#line 1 "F:/Curso MikroC/ACEPIC 40/I2C/I2C_1.c"
void main(){
 PORTD = 0;
 TRISD = 0;

 I2C_Init(100000);
 I2C_Start();
 I2C_Wr(0xA0);
 I2C_Wr(2);
 I2C_Wr(0xAA);
 I2C_Stop();

 Delay_ms(100);

 I2C_Start();
 I2C_Wr(0xA0);
 I2C_Wr(2);
 I2C_Repeated_Start();
 I2C_Wr(0xA1);
 PORTD = I2C_Rd(0u);

 I2C_Stop();
}
