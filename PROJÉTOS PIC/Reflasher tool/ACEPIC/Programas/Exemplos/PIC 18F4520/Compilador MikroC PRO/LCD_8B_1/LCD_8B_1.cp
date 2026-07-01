#line 1 "H:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/LCD_8B_1/LCD_8B_1.c"
#line 1 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"






void LCD_COMANDO(unsigned short cmd)
{
PORTD = cmd;
#line 14 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
 PORTE.F1  = 1;
 PORTE.F1  = 0;
}

void LCD_ENVIA_BYTE (unsigned short control, unsigned short dado)
{
 PORTE.F0  = 0;
#line 22 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
 PORTE.F0  = control;
delay_us(100);
 PORTE.F1  = 0;
#line 27 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
LCD_COMANDO(dado);
}

void LCD_INI()
{
unsigned short conta;

TRISD = 0;
 TRISE.F0  = 0;
 TRISE.F1  = 0;
PORTD = 0;
 PORTE.F0  = 0;
 PORTE.F1  = 0;
delay_ms(15);
#line 43 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
for (conta = 1; conta <= 3; conta++)
 {
#line 46 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
 LCD_COMANDO(0X30);
 delay_ms(5);
 }
#line 51 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
LCD_COMANDO(0x38);
LCD_COMANDO(0x01);
delay_ms(2);
#line 57 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
LCD_COMANDO(0X0C);
#line 60 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
LCD_COMANDO(0X06);
delay_ms(5);
}

void LCD_Write(unsigned int linha, unsigned int col,unsigned char *txt)
{
if (linha == 1)
#line 70 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
#line 75 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
 LCD_ENVIA_BYTE(0,0xC0+(col-1));
do
 {
 LCD_ENVIA_BYTE(1,*txt);
 *txt++;
#line 81 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
 } while (*txt != '\0');
}
void LCD_Clr()
{
LCD_ENVIA_BYTE(0,0X01);
#line 89 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
Delay_ms(2);
}

void LCD_ch(unsigned int linha, unsigned int col,short ch)
{
if (linha == 1)
#line 98 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
#line 103 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
 LCD_ENVIA_BYTE(0,0xC0+(col-1));
#line 107 "h:/pen drive 02/acepic/curso mikroc pro/projetos mikroc/lcd_8b_1/lcd_lib.c"
LCD_ENVIA_BYTE(1,ch);
}
#line 3 "H:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/LCD_8B_1/LCD_8B_1.c"
void main()
{
unsigned short i;
ADCON1 = 0XFF;

LCD_INI();
LCD_Write(1,5,"ACEPIC");


LCD_Write(2,2,"TEC. E TREIN.");


delay_ms(2000);
while(1)
 {
 LCD_Clr();
 for (i=1; i<=16; i++)
 {
 LCD_Ch(1,i,'*');


 delay_ms(50);
 }
 for (i=1; i<=16; i++)
 {
 LCD_Ch(2,i,'*');


 delay_ms(50);
 }
 delay_ms(500);
 LCD_Clr();
 LCD_Write(1,5,"ACEPIC");


 LCD_Write(2,2,"TEC. E TREIN.");


 delay_ms(2000);
 }
}
