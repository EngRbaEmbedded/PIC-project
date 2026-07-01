/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Escrever e eler na memória EEPROM externa via I2C                   *
*Obs.:     Ligar a chave 1 e 3 do DIP DP3                                          *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

#define EEPROM_SDA  PIN_B0
#define EEPROM_SCL  PIN_B1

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
