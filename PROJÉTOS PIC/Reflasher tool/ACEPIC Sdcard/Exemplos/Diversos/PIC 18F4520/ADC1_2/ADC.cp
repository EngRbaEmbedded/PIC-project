#line 1 "D:/ACEPIC PRO/Projetos/ADC1_2/ADC.c"
unsigned int ad, ad2, ad3;
char txt[7];

void main() {
 ADCON1 = 0x0F;

 Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);

 Lcd8_Cmd(Lcd_CURSOR_OFF);

 Lcd8_Cmd(Lcd_Clear);



 do {
 ad = Adc_Read(0);
 ad2 = Adc_Read(1);
 ad3 = Adc_Read(3);

 IntToStr(ad,txt);

 Lcd8_Out(1, 1, "AD1 = ");

 Lcd8_Out(1, 6, txt);

 IntToStr(ad2,txt);

 Lcd8_Out(2, 1, "AD2 = ");

 LCD8_Out(2, 6, txt);

 delay_ms(2000);

 Lcd8_Cmd(LCD_Clear);

 IntToStr(ad3,txt);

 Lcd8_Out(1, 1, "AD3 = ");

 LCD8_Out(1, 6, txt);

 delay_ms(2000);

 Lcd8_Cmd(LCD_Clear);



 } while(1);
}
