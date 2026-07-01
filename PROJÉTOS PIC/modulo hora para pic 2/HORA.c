#include <HORA.h>
#include <lcd8b.c>

#int_EXT
void  EXT_isr(void) 
{
 segundo++;
}

#int_TIMER1
void  TIMER1_isr(void) 
{
   i++;
   if(i>78){i = 0, segundo++;};
   if(segundo>59){segundo = 0, minuto++;};
   if(minuto>59){minuto = 0, hora++;};
   if(hora>23){hora = 0, dia++;};
   if(dia>31){dia = 1, mes++;};
   if(mes>12){mes = 1, ano++;};
}


void main()
{
   lcd_ini();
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
      delay_ms(1000);
      printf(lcd_escreve, "\f   %i/%i/%i %i:%i:%i",ano,mes,dia,hora,minuto,segundo);
   }
   
}
