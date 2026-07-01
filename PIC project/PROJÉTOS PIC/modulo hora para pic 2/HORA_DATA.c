#include <HORA_DATA.h>
#include <lcd.c>

#int_TIMER1
void  TIMER1_isr(void) 
{
   i++;
   if(i>70){i = 1, segundo++;};
   if(segundo>59){segundo = 0, minuto++;};
   if(minuto>59){minuto = 0, hora++;};
   if(hora>23){hora = 0, dia++;};
   if(dia>31){dia = 1, mes++;};
   if(mes>12){mes = 1, ano++;};
}

//#int_EXT
//void  EXT_isr(void) 
//{

//}

//#int_AD
//void  AD_isr(void) 
//{

//}


void main()
{
   lcd_init();
   //setup_adc_ports(AN0_ANALOG|VSS_VDD);
   //setup_adc(ADC_CLOCK_INTERNAL);
   setup_psp(PSP_DISABLED);
   setup_spi(SPI_SS_DISABLED);
   setup_wdt(WDT_OFF);
   setup_timer_0(RTCC_INTERNAL);
   setup_timer_1(T1_INTERNAL|T1_DIV_BY_1);
   setup_timer_2(T2_DISABLED,0,1);
   setup_timer_3(T3_DISABLED|T3_DIV_BY_1);
   setup_comparator(NC_NC_NC_NC);
   setup_vref(FALSE);
   enable_interrupts(INT_TIMER1);
   //enable_interrupts(INT_EXT);
   //enable_interrupts(INT_AD);
   enable_interrupts(GLOBAL);

   while(true)
   {
     if(input(HORA_ACERTAR)){delay_ms(500),selecao++;}
     if(selecao>5){selecao = 1;}
     if(selecao == 1)
     { 
      if(input(INCREMENTO)){delay_ms(500), minuto++;}
      if(input(DECREMENTO)){delay_ms(500), minuto--;}
      if(minuto>59){minuto = 1;} 
      }
     if(selecao == 2)
     {  
      if(input(INCREMENTO)){delay_ms(500), hora++;}
      if(input(DECREMENTO)){delay_ms(500), hora--;}
      if(hora>23){hora = 1;} 
      }
     if(selecao == 3)
     {  
      if(input(INCREMENTO)){delay_ms(500), dia++;}
      if(input(DECREMENTO)){delay_ms(500), dia--;}
      if(dia>31){dia = 1;} 
      }
     if(selecao == 4)
     {  
      if(input(INCREMENTO)){delay_ms(500), mes++;}
      if(input(DECREMENTO)){delay_ms(500), mes--;}
      if(mes>12){mes = 1;} 
      }
     if(selecao == 5)
     {  
      if(input(INCREMENTO)){delay_ms(500), ano++;}
      if(input(DECREMENTO)){delay_ms(500), ano--;} 
      }
     if(selecao>5){selecao = 0;}
     if(a == 1) {printf(LCD_PUTC, "\f");}
      delay_ms(10);
      lcd_gotoxy(1,1);
     printf(LCD_PUTC,"Data: %lu/%02i/%02i \nHora:   %02i:%02i:%02i",ano,mes,dia,hora,minuto,segundo);
     a = 2; 
   }
}
