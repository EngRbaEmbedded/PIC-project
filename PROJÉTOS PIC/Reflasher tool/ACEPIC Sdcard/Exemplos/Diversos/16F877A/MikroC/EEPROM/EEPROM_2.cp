#line 1 "F:/Curso MikroC/ACEPIC 40/EEPROM/EEPROM_2.c"
unsigned short i;

void main()
{
OPTION_REG.F7 = 0;
ADCON1 = 7;

TRISB = 0x0F;

PORTB = 0x00;

Usart_Init(9600);
#line 16 "F:/Curso MikroC/ACEPIC 40/EEPROM/EEPROM_2.c"
Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);
Lcd8_Cmd(Lcd_Clear);
Lcd8_Cmd(Lcd_CURSOR_OFF);

Lcd8_Out(1,2,"Leitura EEPROM");

while(1) {
 if (Usart_Data_Ready())
 {
 i = Usart_Read();
 Usart_Write(i);
 EEPROM_Write(0X10,i);
 }

 if (button(&PORTB,0,100,0))
 {
 LCD8_Out(2,1,"Endereco 0x10:");
#line 36 "F:/Curso MikroC/ACEPIC 40/EEPROM/EEPROM_2.c"
 Lcd8_Chr(2,16, EEPROM_Read(0x10));
 }
 }

}
