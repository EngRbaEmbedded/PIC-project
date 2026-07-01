/*******************************************************************************
*                     Kit de desenvolvimento ACEPIC PRO V2.0                   *
*                      ACEPIC Tecnologia e Treinamento LTDA                    *
*                               www.acepic.com.br                              * 
*                                                                              *
*Objetivo: Teste interrupção Timer 0 - clock interno                           *
*Obs.:     Ligar as chaves 1, 3 e 6 do DIP DP3 e chave 4 do DIP DP4            *
*          Para acertar o relógio:                                             *
*          DIA:  Botão INT_TMR1                                                *
*          MÊS:  Botão BT_CCP                                                  *
*          HORA: Botão 7,8,9 ou C do teclado matricial                         *
*          MINUTOS: Botão *,0,# ou D do tecla matricial                        *
********************************************************************************/
#include<18F4550.h> 
#use delay (clock=8000000)        
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP, CPUDIV1 

#define RTC_SDA  PIN_B0
#define RTC_SCL  PIN_B1

#include "ds1307.c"
#include "LCD8B.c"


void main()
{
  BYTE sec;
  BYTE min;
  BYTE hrs;
  BYTE day;
  BYTE month;
  BYTE yr;
  BYTE dow;

  ds1307_init();
 
  // Set date for -> 13 de Dezembro de 2009 - Domingo
  // Set time for -> 17:30:00
  ds1307_set_date_time(13,12,9,1,17,30,00);

  PORT_B_PULLUPS(true);      //Habilita resistores de Pull-Up
  SET_TRIS_B(0X0F);         /*Configura os 4 bits menos significativos como entrada
                     ... e os 4 bits mais significativos como saída para a porta B*/

  OUTPUT_B(0X0F);         //Limpa Porta B  

  LCD_Ini();

   printf(lcd_escreve,"\f");
 
  while(true)
  {
    ds1307_get_date(day,month,yr,dow);
    ds1307_get_time(hrs,min,sec);

    lcd_pos_xy(1,1);
    printf(lcd_escreve,"\%02d/\%02d/\%02d",day,month,yr);
    lcd_pos_xy(1,2);
    printf(lcd_escreve,"\%02d:\%02d:\%02d", hrs,min,sec);
     
   if (!input(PIN_B2))
      {
      day++;
      if (day>31) day = 1;
      ds1307_set_date_time(day,month,yr,dow,hrs,min,sec);
      delay_ms(300);
      }
    if (input(PIN_C0))
      {
      month++;
      if (month>12) month = 1;
      ds1307_set_date_time(day,month,yr,dow,hrs,min,sec);
      delay_ms(300);
      }
     if (input(PIN_A4))
      {
      hrs++;
      if (hrs>23) hrs = 0;
      ds1307_set_date_time(day,month,yr,dow,hrs,min,sec);
      delay_ms(300);
      }
     if (input(PIN_C2))
      {
      min++;
      if (min>59) min = 0;
      ds1307_set_date_time(day,month,yr,dow,hrs,min,sec);
      delay_ms(300);
      }
  }
} 
