#line 1 "G:/Curso MikroC/ACEPIC 40/LCD_Prop/LCD_Prop.c"
#line 1 "g:/curso mikroc/acepic 40/lcd_prop/lcd4b.c"
#line 12 "g:/curso mikroc/acepic 40/lcd_prop/lcd4b.c"
void LCD_COMANDO(unsigned short cmd)
{
PORTD = cmd;

 PORTE.F1  = 1;
 PORTE.F1  = 0;
}

void LCD_ENVIA_BYTE (unsigned short end, unsigned short dado)
{
 PORTE.F0  = 0;
 PORTE.F0  = end;
delay_us(100);
 PORTE.F1  = 0;
LCD_COMANDO(dado);

}


void LCD_ESCREVE(char c)
{
LCD_ENVIA_BYTE(1,c);
}

void LCD_INI()
{
unsigned short conta;

TRISD = 0;
 TRISE.F0  = 0;
 TRISE.F1  = 0;

PORTD = 0X00;
 PORTE.F0  = 0;
 PORTE.F1  = 0;


delay_ms(15);

for (conta = 1; conta <= 3; conta++)
 {
 LCD_COMANDO(0X03);
 delay_ms(5);
 }


LCD_COMANDO(0x38);
LCD_COMANDO(0x01);
delay_ms(1);
LCD_COMANDO(0X0C);
LCD_COMANDO(0X06);
delay_ms(5);
}

void LCD_Write(unsigned int linha, unsigned int col,unsigned char *txt)
{
if (linha == 1)
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
 LCD_ENVIA_BYTE(0,0xC0+(col-1));

do
 {
 LCD_ESCREVE(*txt);
 *txt++;
 } while (*txt != '\0');
}

void LCD_Clr()
{
LCD_ENVIA_BYTE(0,0X01);
}

void LCD_ch(unsigned int linha, unsigned int col,short ch)
{
if (linha == 1)
 LCD_ENVIA_BYTE(0,0x80+(col-1));
if (linha == 2)
 LCD_ENVIA_BYTE(0,0xC0+(col-1));
if (linha == 3)
 LCD_ENVIA_BYTE(0,0x94+(col-1));
if (linha == 4)
 LCD_ENVIA_BYTE(0,0xD4+(col-1));

LCD_ENVIA_BYTE(1,ch);
}
#line 3 "G:/Curso MikroC/ACEPIC 40/LCD_Prop/LCD_Prop.c"
void main()
{
ADCON1 = 0X07;

LCD_INI();
LCD_Write(1,5,"ACEPIC");
lcd_Write(2,2,"TEC. E TREIN.");

while(1);
}
