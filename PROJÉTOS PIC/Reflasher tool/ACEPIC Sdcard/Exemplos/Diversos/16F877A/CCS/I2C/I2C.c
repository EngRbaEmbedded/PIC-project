#include <16F877A.h>
#fuses HS,NOWDT,NOPROTECT,NOLVP
#use delay(clock=8000000)

#include "LCD8B.c"
#include "2404.c"

void main()
{
  byte rd;

  lcd_ini();
  init_ext_eeprom();
  
  printf(lcd_escreve,"\f   PIC16F877A");
  printf(lcd_escreve,"\nEEPROM I2C TESTE");

  delay_ms(1500);
  
  write_ext_eeprom(0x10,0x43);

  printf(lcd_escreve,"\fEscrevendo: 0x43");
  printf(lcd_escreve,"\nAguarde...");
  
  delay_ms(1500);
  
  rd = read_ext_eeprom(0x10);
  
  printf(lcd_escreve,"\fLeitura em 0x10:");
  printf(lcd_escreve,"\n%x",rd);
    
  
    
  while(TRUE); 

}
