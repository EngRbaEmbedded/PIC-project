#include "BIOS.h"
#include "lcd8b.c"
#include "RELOGIO_DATA.c"
#include "CONTROLE_TEMP.c"
#include "ACELERADOR_MOTOR.c"
//#priority rtcc,int_ext2, int_ad, timer2 

BYTE selecao = 0; 

#INT_EXT2
void EXT2_ISR(void) 
{  
   selecao = selecao + 1;
   if(selecao>5){selecao = 1;} 
   flag = 1;
   A = 0;
   B = 0;
}   

void main()
{  
   enable_interrupts(INT_EXT2);
   enable_interrupts(global);
   ext_int_edge(0,H_TO_L);
   lcd_ini();
   ds1307_init(); 
   setup_timer_2(T2_DIV_BY_16,62,1);         //(1/8000000)*4*16*63= 1.9Khz
   setup_ccp1(CCP_PWM);
   SETUP_ADC_PORTS(AN0_TO_AN3);              //Configura as entradas analógicas RA0,RA1,RA3
   SETUP_ADC(ADC_CLOCK_INTERNAL);            //Configura o conversor AD interno
   //PORT_B_PULLUPS(true);                                                        //Habilita resistores de Pull-Up
   //SET_TRIS_B(0X0F);                                                          /*Configura os 4 bits menos significativos como entrada                         ... e os 4 bits mais significativos como saída para a porta B*/
   //OUTPUT_B(0X0F);                                                            //Limpa Porta B 
   printf(lcd_escreve,"\f");
   ds1307_set_date_time(20, 9, 11, 7, 14, 0, 0); 
   A = 0;   
   acelerador = 0;
   V = 0;
   Perc = 0;
   B = 0;
   while(true)                                                                  //LOOP DE VAREDURA DAS FUNCOES
        { 
         switch(selecao)
               {
                case 1 : RELOGIO_DATA();
                break;
                case 2 : CONTROLE_TEMP();
                break;
				case 3 : ACELERADOR_MOTOR();
				break;
                case 4 : delay_ms(10), printf(lcd_escreve,"\f");
                break;
                //case 3 : state_main = 1;
                //break;
               }   
        }   
   
}
