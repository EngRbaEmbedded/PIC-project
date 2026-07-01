#line 1 "H:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/LCD_4B/LCD_4B.c"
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

void main()
{
unsigned i;

ADCON1 = 0XFF;
#line 24 "H:/Pen Drive 02/ACEPIC/Curso MikroC Pro/Projetos MikroC/LCD_4B/LCD_4B.c"
Lcd_Init();
Lcd_Cmd(_LCD_CURSOR_OFF);

Lcd_Out(1, 1, "LCD Display Text");

while(1) {

 Lcd_Cmd(_LCD_RETURN_HOME);
 Lcd_Cmd(_LCD_UNDERLINE_ON);

 for(i=0;i<=15;i++)
 {
 Lcd_Cmd(_LCD_MOVE_CURSOR_RIGHT);
 Delay_ms(100);
 }
 for(i=0;i<=15;i++)
 {
 Lcd_Cmd(_LCD_MOVE_CURSOR_LEFT);
 Delay_ms(100);
 }

 Lcd_Cmd(_LCD_TURN_OFF);
 Delay_ms(500);
 Lcd_Cmd(_LCD_TURN_ON);

 }

}
