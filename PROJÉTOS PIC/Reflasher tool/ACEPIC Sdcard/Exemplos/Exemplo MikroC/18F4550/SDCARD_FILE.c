/*
 * Nome do Projeto:
     SDCARD_FILE(Demonstração de utilização do módulo ACE SDCARD)

 * Descrição:
     Este projeto consite na criação de um arquivo (ACEPIC.TXT) utilizando a
     biblioteca Mmc_Fat16 do compilador MikroC Pro V3.8.
     O projeto criará o arquivo e também faz 100 leituras do canal AD0 a cada
     1 segundo, armazenando essa leitura no arquivo criado.

 * Configuração:
     Microcontrolador:PIC18F4550
                      http://ww1.microchip.com/downloads/en/DeviceDoc/39632e.pdf
     Placa:           Módulo ACE SDCARD
                      http://www.acepiccamp.com.br/produtos_descricao.asp?lang=pt_BR&codigo_categoria=9&codigo_produto=50
     Oscilador:       HS-PLL, 24.00000 MHz

     SW:              mikroC PRO for PIC
                      http://www.mikroe.com/en/compilers/mikroc/pro/pic/
 * NOTAS:
     - Certifique-se que o cartão SD CARD está formatado no padrão FAT 16 ou somente FAT;
     - Conecte o módulo ACE SDCARD,  através dos flat cables (acompanham o produto),
     aos pinos de conexão da PORTB e PORTC do Kit ACEPIC ou ao seu circuito de acordo com
     o esquema oferecido;
     - Grave o microcontrolador;
     - Se o cartão não estiver inserido no módulo, será mostrada uma mensagem de erro. 
     Neste caso, insira o cartão no módulo e pressione o botão de reset da placa ou 
     reset o seu circuito.

 */

// MMC module connections
sbit Mmc_Chip_Select           at LATC2_bit;  // for writing to output pin always use latch (PIC18 family)
sbit Mmc_Chip_Select_Direction at TRISC2_bit;
// eof MMC module connections

// LCD module connections
sbit LCD_RS at RE0_bit;
sbit LCD_EN at RE1_bit;
sbit LCD_D4 at RD4_bit;
sbit LCD_D5 at RD5_bit;
sbit LCD_D6 at RD6_bit;
sbit LCD_D7 at RD7_bit;

sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D4_Direction at TRISD4_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D7_Direction at TRISD7_bit;

char           filename[11] = "ACEPIC.TXT";          // File names

char txt[7];
char new_line[] = {0x0D,0x0A};

// Creates new file and writes some data to it
void M_Create_New_File() {
  //filename[7] = 'A';
  //Mmc_Fat_Set_File_Date(2010, 4, 19, 9, 0, 0); // Set file date & time info
  Mmc_Fat_Assign(&filename, 0xA0);          // Find existing file or create a new one
  Mmc_Fat_Rewrite();                        // To clear file and start with new data
}

// Main. Uncomment the function(s) to test the desired operation(s)
void main() {
  int sample = 0;
  int adc;
  //#define COMPLETE_EXAMPLE         // comment this line to make simpler/smaller example
  ADCON1 |= 0x0E;                  // Configure AN pins as digital
  CMCON  |= 7;                     // Turn off comparators

  Lcd_Init();                        // Initialize LCD

  Lcd_Cmd(_LCD_CLEAR);               // Clear display
  Lcd_Cmd(_LCD_CURSOR_OFF);          // Cursor off
  Lcd_Out (1,1,"SDCARD:");

  // Initialize SPI1 module
  SPI1_Init_Advanced(_SPI_MASTER_OSC_DIV64, _SPI_DATA_SAMPLE_MIDDLE, _SPI_CLK_IDLE_LOW, _SPI_LOW_2_HIGH);

  // use fat16 quick format instead of init routine if a formatting is needed
  if (Mmc_Fat_Init() == 0) {
    // reinitialize spi at higher speed
    SPI1_Init_Advanced(_SPI_MASTER_OSC_DIV4, _SPI_DATA_SAMPLE_MIDDLE, _SPI_CLK_IDLE_LOW, _SPI_LOW_2_HIGH);

    Lcd_Out(1,9,"OK");

    Lcd_Out(2,1,"Criando Arquivo.");
    //--- Test routines. Uncomment them one-by-one to test certain features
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