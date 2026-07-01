#include<16F877A.h>                  //Aqui é incluso o header (*.h)  para o microcontrolador utilizado.
//#device ADC = 10                      //Define 10 bits para o resultado da conversão AD
#use delay (clock=8000000)	     //Aqui definimos a frequência do cristal para cálculo dos delays
#fuses HS, NOWDT, PUT, BROWNOUT, NOLVP //Configuração dos fusíveis
//#use rs232(baud=9600,parity=N,xmit=PIN_C6,rcv=PIN_C7)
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
 
  // Set date for -> 04 de abril de 2009 - Sábado
  // Set time for -> 11:07:00
  ds1307_set_date_time(04,4,9,6,11,07,00);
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
     
   if (!input(PIN_B0))
      {
      day++;
      if (day>31) day = 1;
      ds1307_set_date_time(day,month,yr,dow,hrs,min,sec);
      delay_ms(300);
      }
    if (!input(PIN_C0))
      {
      month++;
      if (month>12) month = 1;
      ds1307_set_date_time(day,month,yr,dow,hrs,min,sec);
      delay_ms(300);
      }
     if (!input(PIN_B1))
      {
      hrs++;
      if (hrs>23) hrs = 0;
      ds1307_set_date_time(day,month,yr,dow,hrs,min,sec);
      delay_ms(300);
      }
     if (!input(PIN_B2))
      {
      min++;
      if (min>59) min = 0;
      ds1307_set_date_time(day,month,yr,dow,hrs,min,sec);
      delay_ms(300);
      }
  }
} 