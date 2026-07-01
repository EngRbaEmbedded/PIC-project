#line 1 "D:/Curso MikroC Novo/ACEPIC PRO/lcd_prop2/lcd_prop2.c"
#line 1 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"








void LCD_COMANDO(unsigned short cmd)
{
PORTD = cmd;
#line 16 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
 PORTE.F1  = 1;
 PORTE.F1  = 0;
}

void LCD_ENVIA_BYTE (unsigned short end, unsigned short dado)
{
 PORTE.F0  = 0;
#line 24 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
 PORTE.F0  = end;
delay_us(100);
 PORTE.F1  = 0;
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
#line 47 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
for (conta = 1; conta <= 3; conta++)
 {
 LCD_COMANDO(0X30);

 delay_ms(5);
 }

LCD_COMANDO(0x38);
#line 58 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
LCD_COMANDO(0x01);

delay_ms(1);

LCD_COMANDO(0X0C);
#line 67 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
LCD_COMANDO(0X06);
#line 70 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
delay_ms(5);
}

void LCD_Write(unsigned int linha, unsigned int col,unsigned char *txt)
{
if (linha == 1)
#line 78 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
#line 82 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
 LCD_ENVIA_BYTE(0,0xC0+(col-1));
do
 {
 LCD_ENVIA_BYTE(1,*txt);
 *txt++;
 } while (*txt != '\0');

}

void LCD_Clr()
{
LCD_ENVIA_BYTE(0,0X01);


delay_ms(10);
}

void LCD_ch(unsigned int linha, unsigned int col,short ch)
{
if (linha == 1)
#line 104 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
#line 108 "d:/curso mikroc novo/acepic pro/lcd_prop2/lcd8.c"
 LCD_ENVIA_BYTE(0,0xC0+(col-1));

LCD_ENVIA_BYTE(1,ch);


}
#line 3 "D:/Curso MikroC Novo/ACEPIC PRO/lcd_prop2/lcd_prop2.c"
void main()
{
unsigned short i;
ADCON1 = 0X07;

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
