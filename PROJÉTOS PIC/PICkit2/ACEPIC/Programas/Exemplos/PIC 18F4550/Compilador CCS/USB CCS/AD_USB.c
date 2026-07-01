#include <18F4550.h>

#device ADC = 10

#fuses HSPLL,NOWDT,NOPROTECT,NOLVP,NODEBUG,USBDIV,PLL2,CPUDIV1,VREGEN
#use delay(clock=48000000)

#include <stdlib.h>
#include "usb_cdc.h"
#include "LCD8B.c"

int ContaBytes=0;
int32 valor;
int32 volt;
int32 vlt;
unsigned int conta_rec = 0;
boolean usb_1 = false;
boolean VL = false,AL = false;

int in_data[20];
char out_data[20];

void usb_debug_task(void) {
   static int8 last_connected;
   static int8 last_enumerated;
   int8 new_connected;
   int8 new_enumerated;
   static int8 last_cdc;
   int8 new_cdc;

   new_connected=usb_attached();
   new_enumerated=usb_enumerated();
   new_cdc=usb_cdc_connected();
   
   if (new_enumerated);
       //OUTPUT_HIGH(PIN_D7);
   //else
       //OUTPUT_LOW(PIN_D7);

   if (new_cdc);
       //OUTPUT_HIGH(PIN_D7);
   //else
       //OUTPUT_LOW(PIN_D7);

   if (usb_cdc_carrier.dte_present);
       //OUTPUT_HIGH(PIN_D7);
   //else
      // OUTPUT_LOW(PIN_D7);

   //if (new_connected && !last_connected)
   //   printf("USB connected, waiting for enumaration...\r\n\n");
   //if (!new_connected && last_connected)
   //   printf("USB disconnected, waiting for connection...\r\n\n");
   //if (new_enumerated && !last_enumerated)
   //   printf("USB enumerated by PC/HOST\r\n\n");
   //if (!new_enumerated && last_enumerated)
   //   printf("USB unenumerated by PC/HOST, waiting for enumeration...\r\n\n");
   if (new_cdc && !last_cdc) {
      //printf("Serial program initiated on USB<->UART COM Port\r\n\n");
      //printf(usb_cdc_putc, "\r\n\nCCS CDC (Virtual RS232) Example\r\n\n");
      //printf(usb_cdc_Putc,"Sistema Iniciado\r\n");
	printf(lcd_escreve,"\f");	
   }

   last_connected=new_connected;
   last_enumerated=new_enumerated;
   last_cdc=new_cdc;
}

void le_volt()
{
int ad;

valor = 0;

for(ad=0;ad<200;ad++)
    valor = valor + read_adc();

valor = valor/200;

volt = (valor * 5000)/1023;
}


void trata_usb()
{
 ContaBytes = 0;

  if ((in_data[0]=='V')&&(in_data[1]=='O'))
                   {
			   Output_bit(PIN_D0,1);
			   set_adc_channel(0);
                    Delay_us(100);	
                    le_volt();
                    sprintf(out_data,"%ld\r\n", volt);
                    lcd_pos_xy(1,1);
			   printf(lcd_escreve,"AN0 = %ld mV",volt);	
			   Output_bit(PIN_D0,0);
                    }
  if ((in_data[0]=='T')&&(in_data[1]=='E'))
                   {
			   Output_bit(PIN_D1,1);	
			   set_adc_channel(3);
			   Delay_us(100);
                    le_volt();
			   if (volt >= 400) {
							  Output_High(Pin_C2);
							  OUTPUT_BIT(PIN_D7,0);
		 					  OUTPUT_BIT(PIN_C1,0);
							  lcd_pos_xy(16,2);
							  printf(lcd_escreve," ");                           
						        }
			   if (volt <= 285)
							Output_low(Pin_C2);
											
							  	
                    sprintf(out_data,"%ld\r\n", volt);
			   vlt = (volt % 10);
                    volt = volt / 10;	
                    lcd_pos_xy(1,2);
		         printf(lcd_escreve,"\nTemp = %2ld.%ld C",volt,vlt);
			   Output_bit(PIN_D1,0);
                    }
   	   
                   	
usb_1 = 1;
}


void main(void)
{
  char c;
  int i;   

   setup_ADC_ports (AN0_TO_AN3);
   setup_adc(ADC_CLOCK_INTERNAL);

   LCD_ini();

   printf(lcd_escreve,"\fACEPIC PRO  V2.0");
      	
   
 while(true)
	{
		usb_task();
           usb_debug_task();    
         

           if (usb_1)
              {
               printf(usb_cdc_putc,out_data);
               usb_1 = 0;
               }

           if (usb_cdc_kbhit())
              {
              c=usb_cdc_getc();
              in_data[conta_rec] = c;
              conta_rec++;
              if (c==0x0D) 
                 {
                  conta_rec = 0;
            
                  trata_usb();
                  for (i=0;i<=19;i++) in_data[i] = '\0'; 
                 }
              }
         if (!input(PIN_B0))
            {
            VL = ~VL;
            OUTPUT_BIT(PIN_D7,VL);
		 OUTPUT_BIT(PIN_C1,VL);
		lcd_pos_xy(16,2);
            if (VL) printf(lcd_escreve,"*");
		 else printf(lcd_escreve," ");
            delay_ms(300);
            }	
        
        	   	             
      }
}


