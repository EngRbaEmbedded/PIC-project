#line 1 "F:/ACEPIC_PRO/Exemplos/PIC 18F4550/LCD/LCD_8B.c"
void main()
{
unsigned i;

ADCON1 = 0x0F;
#line 9 "F:/ACEPIC_PRO/Exemplos/PIC 18F4550/LCD/LCD_8B.c"
Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);
Lcd8_Cmd(Lcd_Clear);
Lcd8_Cmd(Lcd_CURSOR_OFF);

Lcd8_Out(1, 1, "LCD Display Text");

while(1) {

 Lcd8_Cmd(LCD_RETURN_HOME);
 Lcd8_Cmd(LCD_UNDERLINE_ON);

 for(i=0;i<=15;i++)
 {
 Lcd8_Cmd(LCD_MOVE_CURSOR_RIGHT);
 Delay_ms(100);
 }
 for(i=0;i<=15;i++)
 {
 Lcd8_Cmd(LCD_MOVE_CURSOR_LEFT);
 Delay_ms(100);
 }

 Lcd8_Cmd(LCD_TURN_OFF);
 Delay_ms(500);
 Lcd8_Cmd(LCD_TURN_ON);

 }

}
