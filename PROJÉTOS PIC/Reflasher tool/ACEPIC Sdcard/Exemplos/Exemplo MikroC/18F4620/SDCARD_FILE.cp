#line 1 "G:/ACEPIC/CDS Kits ACEPIC/CD ACE SDCARD/Programas/Exemplos/Exemplo MikroC/18F4620/SDCARD_FILE.c"
#line 33 "G:/ACEPIC/CDS Kits ACEPIC/CD ACE SDCARD/Programas/Exemplos/Exemplo MikroC/18F4620/SDCARD_FILE.c"
sbit Mmc_Chip_Select at LATC2_bit;
sbit Mmc_Chip_Select_Direction at TRISC2_bit;



sbit LCD_RS at RE0_bit;
sbit LCD_EN at RE1_bit;
sbit LCD_D4 at RB4_bit;
sbit LCD_D5 at RB5_bit;
sbit LCD_D6 at RB6_bit;
sbit LCD_D7 at RB7_bit;

sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D4_Direction at TRISB4_bit;
sbit LCD_D5_Direction at TRISB5_bit;
sbit LCD_D6_Direction at TRISB6_bit;
sbit LCD_D7_Direction at TRISB7_bit;

char filename[11] = "ACEPIC.TXT";

char txt[7];
char new_line[] = {0x0D,0x0A};


void M_Create_New_File() {

 Mmc_Fat_Assign(&filename, 0xA0);
 Mmc_Fat_Rewrite();
}


void main() {
 int sample = 0;
 int adc;

 ADCON1 |= 0x0E;
 CMCON |= 7;

 Lcd_Init();

 Lcd_Cmd(_LCD_CLEAR);
 Lcd_Cmd(_LCD_CURSOR_OFF);
 Lcd_Out (1,1,"SDCARD:");


 SPI1_Init_Advanced(_SPI_MASTER_OSC_DIV64, _SPI_DATA_SAMPLE_MIDDLE, _SPI_CLK_IDLE_LOW, _SPI_LOW_2_HIGH);


 if (Mmc_Fat_Init() == 0) {

 SPI1_Init_Advanced(_SPI_MASTER_OSC_DIV4, _SPI_DATA_SAMPLE_MIDDLE, _SPI_CLK_IDLE_LOW, _SPI_LOW_2_HIGH);

 Lcd_Out(1,9,"OK");

 Lcd_Out(2,1,"Criando Arquivo.");

 M_Create_New_File();

 Mmc_Fat_Write("ACEPIC Tecnologia e Treinamento LTDA",36);

 Mmc_Fat_Write(new_line,2);

 Delay_ms(100);

 Lcd_Out(2,1,"                ");
 Lcd_Out(2,1,"ADC = ");

 while (sample<=99)
 {
 adc = ADC_Read(0);
 WordToStr(adc,txt);
 Lcd_Out(2,7,txt);
 Mmc_Fat_Write("ADC = ",7);
 Mmc_Fat_Write(txt,5);
 Mmc_Fat_Write(new_line,2);
 delay_ms(1000);
 sample++;
 }

 Lcd_Out(2,1,"                ");
 Lcd_Out(2,1,"Arquivo Criado.");

 }
 else {
 Lcd_Out(1,9,"Erro");
 }
 while(1);

}
