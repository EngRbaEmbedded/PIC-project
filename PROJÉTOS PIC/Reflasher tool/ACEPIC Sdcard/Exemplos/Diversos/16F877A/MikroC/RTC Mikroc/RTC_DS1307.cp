#line 1 "G:/Curso MikroC/ACEPIC 40/RTC Mikroc/RTC_DS1307.c"

unsigned short segundo, minuto, hora, semana, dia, mes, ano;


void ds1307_init(void)
{
I2C_Init(100000);
I2C_Start();
I2C_Wr(0xD0);
I2C_Wr(0x01);

I2C_Wr(0x00);
I2C_Wr(0x08);
I2C_Wr(0x00);
I2C_Wr(0x26);
I2C_Wr(0x06);
I2C_Wr(0x08);
I2C_Stop();

delay_ms(1);

I2C_Start();
I2C_Wr(0xD0);
I2C_Wr(0x00);
I2C_Wr(0x00);
I2C_Stop();
}

void ds1307_escreve()
{
I2C_Start();
I2C_Wr(0xD0);
I2C_Wr(0x01);

I2C_Wr(minuto);
I2C_Wr(hora);
I2C_Wr(0x00);
I2C_Wr(dia);
I2C_Wr(mes);
I2C_Wr(0x08);
I2C_Stop();
}

void ds1307_leitura()
{
I2C_Start();
I2C_Wr(0xD0);
I2C_Wr(0x00);
I2C_Repeated_Start();
I2C_Wr(0xD1);
segundo = I2C_Rd(1);
minuto = I2C_Rd(1);
hora = I2C_Rd(1);
semana = I2C_Rd(1);
dia = I2C_Rd(1);
mes = I2C_Rd(1);
ano = I2C_Rd(0);
I2C_Stop();
}



void esc_LCD(unsigned short linha,unsigned short coluna )
{
unsigned short col;

col = coluna;
#line 83 "G:/Curso MikroC/ACEPIC 40/RTC Mikroc/RTC_DS1307.c"
Lcd8_Chr(linha,coluna,((hora & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha,coluna+1,(hora & 0x0F) + 0x30);
Lcd8_Chr(linha,coluna+2,':');
Lcd8_Chr(linha,coluna+3,((minuto & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha,coluna+4,(minuto & 0x0F) + 0x30);
Lcd8_Chr(linha,coluna+5,':');
Lcd8_Chr(linha,coluna+6,((segundo & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha,coluna+7,(segundo & 0x0F) + 0x30);

coluna = col;

Lcd8_Chr(linha+1,coluna,((dia & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha+1,coluna+1,(dia & 0x0F) + 0x30);
Lcd8_Chr(linha+1,coluna+2,'/');
Lcd8_Chr(linha+1,coluna+3,((mes & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha+1,coluna+4,(mes & 0x0F) + 0x30);
Lcd8_Chr(linha+1,coluna+5,'/');
Lcd8_Chr(linha+1,coluna+6,((ano & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha+1,coluna+7,(ano & 0x0F) + 0x30);
}

void main()
{
ADCON1 = 0X07;
#line 109 "G:/Curso MikroC/ACEPIC 40/RTC Mikroc/RTC_DS1307.c"
TRISB = 0b00001111;
PORTB = 0b00000000;
OPTION_REG.F7 = 0;

Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);
Lcd8_Cmd(LCD_CURSOR_OFF);
Lcd8_Out(1, 1, " RTC UTILIZANDO ");
Lcd8_Out(2, 1, "  I2C-DS1307    ");

ds1307_init();

delay_ms(2000);

Lcd8_Cmd(LCD_CLEAR);
Lcd8_Out(1,1,"Hora: ");
Lcd8_Out(2,1,"Data: ");

while(1) {
 ds1307_leitura();
#line 129 "G:/Curso MikroC/ACEPIC 40/RTC Mikroc/RTC_DS1307.c"
 esc_LCD(1,7);

 if (!PORTB.F0)
 {
 hora++;

 if (hora == 0x0A) hora = 0x10;
 if (hora == 0x1A) hora = 0x20;
 if (hora >= 0x24) hora = 0x00;

 ds1307_escreve();
 delay_ms(300);
 }
 if (!PORTB.F1)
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
 if (!PORTB.F2)
 {
 dia++;

 if (dia == 0x0A) dia = 0x10;
 if (dia == 0x1A) dia = 0x20;
 if (dia == 0x2A) dia = 0x30;
 if (dia >= 0x32) dia = 0x01;
 ds1307_escreve();
 delay_ms(300);
 }
 if (!PORTB.F3)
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
