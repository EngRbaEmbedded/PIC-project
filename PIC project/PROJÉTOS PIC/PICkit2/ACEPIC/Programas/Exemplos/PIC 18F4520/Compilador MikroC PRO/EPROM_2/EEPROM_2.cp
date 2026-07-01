#line 1 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/EPROM_2/EEPROM_2.c"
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

unsigned short i;
 void main()
 {
 ADCON1 = 0XFF;

 UART1_Init(9600);

 Lcd_Init();

 Lcd_Cmd(_LCD_CURSOR_OFF);

 Lcd_Out(1,2,"Leitura EEPROM");

 while(1)
 {
 if (UART1_Data_Ready())
 {
 i = UART1_Read();
 UART1_Write(i);
 EEPROM_Write(0X10,i);
 }

 if (button(&PORTB,0,100,0))
 {
 LCD_Out(2,1,"Endereco 0x10:");
#line 44 "E:/ACEPIC/Curso MikroC Pro/Projetos MikroC/EPROM_2/EEPROM_2.c"
 LCD_Chr(2,16, EEPROM_Read(0x10));
 }
 }
}
