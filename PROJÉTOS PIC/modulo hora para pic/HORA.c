#include "C:\Documents and Settings\antonio\Desktop\modulo hora para pic\HORA.h"
//#include <lcd.c>
#int_EXT

void  EXT_isr(void) 
{

}

#int_TIMER1
void  TIMER1_isr(void) 
{
   i++;
   if(i>128){i = 0, segundo++;};
   if(segundo>59){segundo = 0, minuto++;};
   if(minuto>59){minuto = 0, hora++;};
   if(hora>23){hora = 0, dia++;};
   if(dia>31){dia = 1, mes++;};
   if(mes>12){mes = 1, ano++;};
}


void main()
{
   //lcd_init();
   setup_adc_ports(NO_ANALOGS);
   setup_adc(ADC_OFF);
   setup_psp(PSP_DISABLED);
   setup_spi(SPI_SS_DISABLED);
   setup_timer_0(RTCC_INTERNAL|RTCC_DIV_1);
   setup_timer_1(T1_INTERNAL|T1_DIV_BY_1);
   setup_timer_2(T2_DISABLED,0,1);
   setup_comparator(NC_NC_NC_NC);
   setup_vref(FALSE);
   enable_interrupts(INT_EXT);
   enable_interrupts(INT_TIMER1);
   enable_interrupts(GLOBAL);

   while(true)
   {
      //printf(LCD_PUTC, "segundo=%u",segundo);
   }
}
