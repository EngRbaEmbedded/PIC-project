#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/I2C/I2C.c"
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

unsigned short i;

void Escreve_mem(short end, short dado)
{
I2C1_Start();
I2C1_Wr(0xA0);
I2C1_Wr(end);
I2C1_Wr(dado);
I2C1_Stop();
delay_ms(5);
}

short Le_mem(short end)
{
short leitura;
I2C1_Start();
I2C1_Wr(0xA0);
I2C1_Wr(end);
I2C1_Repeated_Start();
I2C1_Wr(0xA1);
leitura = I2C1_Rd(0u);
I2C1_Stop();
}



void main()
{
ADCON1 = 0XFF;

Lcd_Init();

Lcd_Cmd(_LCD_CURSOR_OFF);

Lcd_Out(1,2,"Memoria 24C04.");

I2C1_Init(100000);

Escreve_mem(0,'C');
Escreve_mem(1,'A');
Escreve_mem(2,'R');
Escreve_mem(3,'L');
Escreve_mem(4,'O');
Escreve_mem(5,'S');

delay_ms(1000);

Lcd_Chr(2,1,Le_mem(0));
Lcd_Chr(2,2,Le_mem(1));
Lcd_Chr(2,3,Le_mem(2));
Lcd_Chr(2,4,Le_mem(3));
Lcd_Chr(2,5,Le_mem(4));
Lcd_Chr(2,6,Le_mem(5));

while(1)
 {
 }

}
