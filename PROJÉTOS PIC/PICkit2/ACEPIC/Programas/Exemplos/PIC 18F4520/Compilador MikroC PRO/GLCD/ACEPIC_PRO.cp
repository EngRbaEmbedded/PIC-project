#line 1 "E:/Projetos/Palestra/ACEPIC_PRO.c"

const code char ACEPIC_GLCD[1024];



char GLCD_DataPort at PORTD;

sbit GLCD_CS1 at RB5_bit;
sbit GLCD_CS2 at RB4_bit;
sbit GLCD_RS at RB0_bit;
sbit GLCD_RW at RB2_bit;
sbit GLCD_EN at RB1_bit;
sbit GLCD_RST at RB3_bit;

sbit GLCD_CS1_Direction at TRISB5_bit;
sbit GLCD_CS2_Direction at TRISB4_bit;
sbit GLCD_RS_Direction at TRISB0_bit;
sbit GLCD_RW_Direction at TRISB2_bit;
sbit GLCD_EN_Direction at TRISB1_bit;
sbit GLCD_RST_Direction at TRISB3_bit;


unsigned long ad;
long tensao, adc, ponto;
int x=0, y;
short conta_1000 = 0;
short intp = 0;

void interrupt()
{
#line 32 "E:/Projetos/Palestra/ACEPIC_PRO.c"
if (INTCON.TMR0IF == 1)
 {
 INTCON.TMR0IF = 0;
 TMR0L = 61;

 conta_1000++;
 if (conta_1000 >= 80)
 {
 intp = 1;
 conta_1000 = 0;
 }


 }
}

long le_temp()
{
int i;
ad = 0;
for (i=0;i<=99;i++)
 ad = ad + Adc_Read(3);
return ad/100;
}

void inicia()
{
short i;
Glcd_Fill(0x00);

Glcd_Image(ACEPIC_GLCD);
Delay_ms(5000);
Glcd_Fill(0x00);
for (i=2; i<=8; i++)
 Glcd_Line(0,i*5,2,i*5,1);
for (i=0;i<=12;i++)
 Glcd_Line(i*10,38,i*10,40,1);

Glcd_V_Line(10, 40, 0, 1);
Glcd_H_Line(0, 120, 40, 1);




Glcd_Set_Font(Font_Glcd_5x7 , 5, 7, 32);
Glcd_Set_Font(Character8x7, 8, 7, 32);
Glcd_Write_Text("AQ. Desligado", 1, 6, 1);
}

void main() {
 unsigned short counter;
 char *someText;

 TRISA.RA3 = 1;
 PORTC = 0x00;
 TRISC = 0x01;

 ADCON1 = 0X0B;

 Glcd_Init();
 Glcd_Fill(0x00);

 Glcd_Image(ACEPIC_GLCD);
 Delay_ms(2000);
 Glcd_Fill(0x00);

 Glcd_Set_Font(Character8x7, 8, 7, 32);
 Glcd_Write_Text("Temp. Control", 8, 3, 2);
 Delay_ms(2000);
#line 109 "E:/Projetos/Palestra/ACEPIC_PRO.c"
 T0CON = 0b11000111;
#line 114 "E:/Projetos/Palestra/ACEPIC_PRO.c"
 INTCON = 0b10100000;

 TMR0L = 61;

 inicia();


 while(1) {
 if (intp)
 {
 if (x>120)
 {
 x = 0;
 inicia();

 }
 tensao = (le_temp() * 5000) / 1023;
 adc = ((tensao/100)%10) + 0x30;
 ponto = (adc - 0x30) * 10;
 Glcd_Write_Char(adc, 56, 0, 1);
 adc = ((tensao/10)%10) + 0x30;
 ponto = ponto + (adc - 0x30);
 Glcd_Write_Char(adc, 64, 0, 1);

 Glcd_Write_Char('C', 75, 0, 1);
 y = 50 - ponto ;
 Glcd_Dot(x,y,1);
 x++;
 intp = 0;
 }
 if (PORTC.RC0==1) {
 PORTC.RC1 = 1;

 Glcd_Write_Text("AQ. Acionado ", 1, 6, 1);
 }
 if (tensao >= 400) {
 PORTC.RC2 = 1;
 PORTC.RC1 = 0;
 Glcd_Write_Text("AQ. Desligado", 1, 6, 1);
 }
 if (tensao <= 285) PORTC.RC2 = 0;
 }
}
