#line 1 "F:/ACEPIC/CDS Kits ACEPIC/CD ACEPIC PRO V2.0/Programas/Exemplos/PIC 18F4550/LCD 8 bits MIKROC PRO/LCD_8B.c"
#line 1 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"






void LCD_COMANDO(unsigned short cmd)
{
PORTD = cmd;
#line 14 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
 PORTE.F1  = 1;
 PORTE.F1  = 0;
}

void LCD_ENVIA_BYTE (unsigned short control, unsigned short dado)
{
 PORTE.F0  = 0;
#line 22 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
 PORTE.F0  = control;
delay_us(100);
 PORTE.F1  = 0;
#line 27 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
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
#line 43 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
for (conta = 1; conta <= 3; conta++)
 {
#line 46 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
 LCD_COMANDO(0X30);
 delay_ms(5);
 }
#line 51 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
LCD_COMANDO(0x38);
LCD_COMANDO(0x01);
delay_ms(2);
#line 57 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
LCD_COMANDO(0X0C);
#line 60 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
LCD_COMANDO(0X06);
delay_ms(5);
}

void LCD_Write(unsigned int linha, unsigned int col,unsigned char *txt)
{
if (linha == 1)
#line 70 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
#line 75 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
 LCD_ENVIA_BYTE(0,0xC0+(col-1));
do
 {
 LCD_ENVIA_BYTE(1,*txt);
 *txt++;
#line 81 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
 } while (*txt != '\0');
}
void LCD_Clr()
{
LCD_ENVIA_BYTE(0,0X01);
#line 89 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
Delay_ms(2);
}

void LCD_ch(unsigned int linha, unsigned int col,short ch)
{
if (linha == 1)
#line 98 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
#line 103 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
 LCD_ENVIA_BYTE(0,0xC0+(col-1));
#line 107 "f:/acepic/cds kits acepic/cd acepic pro v2.0/programas/exemplos/pic 18f4550/lcd 8 bits mikroc pro/lcd_lib.c"
LCD_ENVIA_BYTE(1,ch);
}
#line 3 "F:/ACEPIC/CDS Kits ACEPIC/CD ACEPIC PRO V2.0/Programas/Exemplos/PIC 18F4550/LCD 8 bits MIKROC PRO/LCD_8B.c"
void main()
{
ADCON1 = 0XFF;

LCD_INI();
LCD_Clr();
#line 11 "F:/ACEPIC/CDS Kits ACEPIC/CD ACEPIC PRO V2.0/Programas/Exemplos/PIC 18F4550/LCD 8 bits MIKROC PRO/LCD_8B.c"
LCD_Write(1,5,"ACEPIC");
#line 14 "F:/ACEPIC/CDS Kits ACEPIC/CD ACEPIC PRO V2.0/Programas/Exemplos/PIC 18F4550/LCD 8 bits MIKROC PRO/LCD_8B.c"
LCD_Write(2,2,"TEC. E TREIN.");
while(1);
}
