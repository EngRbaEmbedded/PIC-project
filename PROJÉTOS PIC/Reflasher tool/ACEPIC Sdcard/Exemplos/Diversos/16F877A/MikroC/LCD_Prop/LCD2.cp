#line 1 "F:/Curso MikroC/ACEPIC 40/LCD_Prop/LCD2.c"


void main()
{
ADCON1 = 0X07;

LCD_INI();
LCD_Write(1,5,"ACEPIC");
lcd_Write(2,2,"TEC. E TREIN.");

while(1);
}
