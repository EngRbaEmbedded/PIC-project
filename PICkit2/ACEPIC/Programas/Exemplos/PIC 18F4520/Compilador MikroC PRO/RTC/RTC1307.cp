#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/RTC/RTC1307.c"
#line 1 "e:/acepic/curso mikroc pro/projetos mikroc/rtc/ds1307.c"

unsigned short segundo, minuto, hora, semana, dia, mes, ano;

void ds1307_init(void)
{
I2C1_Init(100000);
I2C1_Start();
I2C1_Wr(0xD0);
I2C1_Wr(0x01);

I2C1_Wr(0x00);
I2C1_Wr(0x08);
I2C1_Wr(0x00);
I2C1_Wr(0x01);
I2C1_Wr(0x01);
I2C1_Wr(0x10);
I2C1_Stop();

delay_ms(1);

I2C1_Start();
I2C1_Wr(0xD0);
I2C1_Wr(0x00);
I2C1_Wr(0x00);
I2C1_Stop();
}

void ds1307_escreve()
{
I2C1_Start();
I2C1_Wr(0xD0);
I2C1_Wr(0x01);

I2C1_Wr(minuto);
I2C1_Wr(hora);
I2C1_Wr(0x00);
I2C1_Wr(dia);
I2C1_Wr(mes);
I2C1_Wr(0x10);
I2C1_Stop();
}

void ds1307_leitura()
{
I2C1_Start();
I2C1_Wr(0xD0);
I2C1_Wr(0x00);
I2C1_Repeated_Start();
I2C1_Wr(0xD1);
segundo = I2C1_Rd(1);
minuto = I2C1_Rd(1);
hora = I2C1_Rd(1);
semana = I2C1_Rd(1);
dia = I2C1_Rd(1);
mes = I2C1_Rd(1);
ano = I2C1_Rd(0);
I2C1_Stop();
}
#line 3 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/RTC/RTC1307.c"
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


void esc_LCD(unsigned short linha,unsigned short coluna )
{
unsigned short col;

col = coluna;
#line 38 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/RTC/RTC1307.c"
Lcd_Chr(linha,coluna,((hora & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha,coluna+1,(hora & 0x0F) + 0x30);
Lcd_Chr(linha,coluna+2,':');
Lcd_Chr(linha,coluna+3,((minuto & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha,coluna+4,(minuto & 0x0F) + 0x30);
Lcd_Chr(linha,coluna+5,':');
Lcd_Chr(linha,coluna+6,((segundo & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha,coluna+7,(segundo & 0x0F) + 0x30);

coluna = col;

Lcd_Chr(linha+1,coluna,((dia & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha+1,coluna+1,(dia & 0x0F) + 0x30);
Lcd_Chr(linha+1,coluna+2,'/');
Lcd_Chr(linha+1,coluna+3,((mes & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha+1,coluna+4,(mes & 0x0F) + 0x30);
Lcd_Chr(linha+1,coluna+5,'/');
Lcd_Chr(linha+1,coluna+6,((ano & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha+1,coluna+7,(ano & 0x0F) + 0x30);
}

void main() {
#line 61 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/RTC/RTC1307.c"
TRISB = 0b00001111;
PORTB = 0b00000000;
INTCON2.RBPU = 0;

ADCON1 = 0XFF;
#line 69 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/RTC/RTC1307.c"
Lcd_Init();
Lcd_Cmd(_LCD_CURSOR_OFF);
Lcd_Out(1, 1, " RTC UTILIZANDO ");
Lcd_Out(2, 1, "   I2C-DS1307   ");

ds1307_init();

delay_ms(2000);

Lcd_Cmd(_LCD_CLEAR);
Lcd_Out(1,1,"Hora: ");
Lcd_Out(2,1,"Data: ");

while(1) {
 ds1307_leitura();
#line 85 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/RTC/RTC1307.c"
 esc_LCD(1,7);

 if (!PORTB.RB0)
 {
 hora++;

 if (hora == 0x0A) hora = 0x10;
 if (hora == 0x1A) hora = 0x20;
 if (hora >= 0x24) hora = 0x00;

 ds1307_escreve();
 delay_ms(300);
 }
 if (!PORTB.RB1)
 {
 minuto++;

 if (minuto == 0x0A) minuto = 0x10;
 if (minuto == 0x1A) minuto = 0x20;
 if (minuto == 0x2A) minuto = 0x30;
 if (minuto == 0x3A) minuto = 0x40;
 if (minuto == 0x4A) minuto = 0x50;
 if (minuto >= 0x60) minuto = 0x00;

 ds1307_escreve();
 delay_ms(300);
 }
 if (!PORTB.RB2)
 {
 dia++;

 if (dia == 0x0A) dia = 0x10;
 if (dia == 0x1A) dia = 0x20;
 if (dia == 0x2A) dia = 0x30;
 if (dia >= 0x32) dia = 0x01;
 ds1307_escreve();
 delay_ms(300);
 }
 if (!PORTB.RB3)
 {
 mes++;

 if (mes == 0x0A) mes = 0x10;
 if (mes >= 0x13) mes = 0x01;
 ds1307_escreve();
 delay_ms(300);
 }
 delay_ms(50);
 }
}
