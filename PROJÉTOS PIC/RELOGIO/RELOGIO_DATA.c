#include "ds1307.c"

#define botao1 PIN_A4
#define botao2 PIN_C0
#define botao3 PIN_B1


void RELOGIO_DATA();
BYTE day,mth,yr,dow,hr,min,sec,sinal = 1,set = 0,Almin = 0,Alhr = 0;
int16 ciclo = 0;

void RELOGIO_DATA()
{
      ds1307_get_date(day,mth,yr,dow); 
      ds1307_get_time(hr,min,sec);

   
      delay_ms(200);
      if(input(botao1)){set++;}
      if(set==1) {
                 delay_ms(50);
                 lcd_pos_xy(16,2);
                 lcd_escreve("m");
                 if(input(botao2))min++; 
                 if(!input(botao3))min--;
                 if(min>59)min = 1;
                 ds1307_set_date_time(day,mth,yr,dow,hr,min,sec);
      			 }           
      if(set==2) {
                 delay_ms(50);
                 lcd_pos_xy(16,2);
                 lcd_escreve("H");
                 if(input(botao2))hr++;
                 if(!input(botao3))hr--; 
                 if(hr>23)hr = 1;
                 ds1307_set_date_time(day,mth,yr,dow,hr,min,sec);
                 }           
      if(set==3) {
                 delay_ms(50);
                 lcd_pos_xy(16,2);
                 lcd_escreve(" ");
                 lcd_pos_xy(16,1);
                 lcd_escreve("Y");
                 if(input(botao2))yr++;
                 if(!input(botao3))yr--; 
                 ds1307_set_date_time(day,mth,yr,dow,hr,min,sec);
                 }           
      if(set==4) {
                 delay_ms(50);
                 lcd_pos_xy(16,1);
                 lcd_escreve("M");
                 if(input(botao2))mth++;
                 if(!input(botao3))mth--; 
                 if(mth>12)mth = 1;
                 ds1307_set_date_time(day,mth,yr,dow,hr,min,sec);
                 }           
      if(set==5) {
                 delay_ms(50);
                 lcd_pos_xy(16,1);
                 lcd_escreve("D");
                 if(input(botao2))day++;
                 if(!input(botao3))day--; 
                 if(day>31)day = 1;
                 ds1307_set_date_time(day,mth,yr,dow,hr,min,sec);
                 } 
      if(set==6) {
                  delay_ms(50);
                  if(input(botao2))
                 {
                  Almin++;
                 }
                  if(!input(botao3))
                 {
                  Alhr++; 
                 }  
                  if(Almin>59)Almin = 1;
                  if(Alhr>23)Alhr = 1;
                  lcd_pos_xy(1,1);
                  lcd_escreve("\fAlarme?  Hr : Min");
                  lcd_pos_xy(5,2);
                  printf(lcd_escreve,"\%02d : \%02d ",Alhr,Almin);
                  return;
                 }                     
      if(set>6)  {
                 lcd_escreve("\f");
                 lcd_pos_xy(7,1);
                 lcd_escreve("Seted");
                 delay_ms(500);
                 set = 0; 
                 }           
   
      lcd_pos_xy(3,1);
      printf(lcd_escreve,"\%02d / \%02d / \%02d",day,mth,yr);
      delay_us(50);
      lcd_pos_xy(3,2);
      printf(lcd_escreve,"\%02d : \%02d : \%02d",hr,min,sec);
      delay_us(50);
      


	  if(hr == Alhr && min == Almin && sec > 0 && sec < 42)
        {
         if(sinal == 1){ ciclo = ciclo+20; if(ciclo == 500){sinal = 2;}}
         if(sinal == 2){ciclo = ciclo-20; if(ciclo == 0){sinal = 1;}}
        }

        if(sec >= 42){ciclo = 0, sinal = 1;}
        set_pwm1_duty(ciclo);

      return;
}
      

