///////////////////////////////////////////////////////////////////////////////
//                                                                           // 
//                    Placa de desenvolvimento ACE PIC 40                    // 
//                                                                           //
// Projeto:    Escrever mensagem no display                                  //
//             Escrita e leitura I2C                                         //
//                                                                           //
// Compilador: CCS C                                                         //
//                                                                           //
///////////////////////////////////////////////////////////////////////////////

#include <18F452.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)
#use rs232(baud=9600, xmit = PIN_C6, rcv = PIN_C7)

#include "LCD_8B.c"
#include "2404.c"

void main() {
  byte rd;

  lcd_ini();
  init_ext_eeprom();
  
  printf("TESTE DE FUNCIONAMENTO DA I2C\n\r");
  printf("=============================\n\r");
  printf("\n\rPlaca de desenvolvimento ACE PIC 40\r\n");
  printf("\n\rMicrocontrolador PIC 16F877;\r\n");
  printf("Baudrate = 9600 BPS;\r\n");
  printf("DataBits = 8.\r\n");
  printf("\r\n");
  printf("\r\nEscreve um valor no endereço 0x10 da EEPROM 24C04 e\r\n");
  printf("faz a leitura neste mesmo endereço mostrando na serial e\r\n");
  printf("no Display.\r\n"); 
  
  printf(lcd_escreve,"\f   PIC16F877A");
  printf(lcd_escreve,"\n EEPROM Test");
  
  write_ext_eeprom(0x10,0x43);
  printf(lcd_escreve,"\fEscrevendo: 0x43");
  printf(lcd_escreve,"\nAguarde...");
  printf("\r\nEscrevendo 0x43 no endereço 0x10 da EEPROM...\r\n");
  printf("Aguarde...\r\n");
  
  delay_ms(1000);
  
  rd = read_ext_eeprom(0x10);
  printf(lcd_escreve,"\fLeitura em 0x10:");
  printf(lcd_escreve,"\n%x",rd);
  printf("\r\nLeitura da EEPROM no endereço 0x10: %x\r\n",rd);
  
  
    
  while(TRUE);; 

}

