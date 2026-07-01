#line 1 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"








void LCD_COMANDO(unsigned short cmd)
{
PORTD = cmd;
#line 16 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
 PORTE.F1  = 1;
 PORTE.F1  = 0;
}

void LCD_ENVIA_BYTE (unsigned short end, unsigned short dado)
{
 PORTE.F0  = 0;
#line 24 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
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
#line 47 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
for (conta = 1; conta <= 3; conta++)
 {
 LCD_COMANDO(0X30);

 delay_ms(5);
 }

LCD_COMANDO(0x38);
#line 58 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
LCD_COMANDO(0x01);

delay_ms(1);

LCD_COMANDO(0X0C);
#line 67 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
LCD_COMANDO(0X06);
#line 70 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
delay_ms(5);
}

void LCD_Write(unsigned int linha, unsigned int col,unsigned char *txt)
{
if (linha == 1)
#line 78 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
#line 82 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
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
#line 104 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
#line 108 "D:/Curso MikroC/ACEPIC 40/LCD2/LCD8B.c"
 LCD_ENVIA_BYTE(0,0xC0+(col-1));

LCD_ENVIA_BYTE(1,ch);


}
