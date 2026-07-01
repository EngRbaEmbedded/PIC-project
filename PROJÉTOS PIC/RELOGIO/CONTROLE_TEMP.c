#define aquecedor  PIN_C1
#define baquecedor PIN_A4
//#define botao2 PIN_B0
//#define botao3 PIN_B1
#define botao4 PIN_C0

void CONTROLE_TEMP(void);
byte flag = 0, flag3 = 0, valor1 = 0, valor2 = 0, valor3 = 0, contmedia = 0, sensor = 0, Tmax = 0,Tmin = 0; 
boolean flag2 = 0; 
float temperatura = 0, media = 0;
signed long int ciclo2 = 0;


void CONTROLE_TEMP()
{  
   SET_ADC_CHANNEL(3);                  //Configura o canal de leitura 3
   if(flag == 1) {lcd_escreve("\f  Temperature \n    control"), delay_ms(1000), flag = 2;}  
   delay_us(100);                       //Tempo de ajuste do canal (necess·rio) 
   sensor = READ_ADC();                 //Faz a convers„o AD e a salva na vari·vel ad3
   contmedia++;
   
   if(contmedia == 1){valor1 = sensor;}
   if(contmedia == 2){valor2 = sensor;}
   if(contmedia == 3){valor3 = sensor;}
   if(contmedia > 3)
     {
      media = (valor1 + valor2 + valor3)/3;
      temperatura = media * 0.48876, contmedia = 0;       // ((5*media)/1023)*(1000mV/10mV)
     }
   if(input(baquecedor))
     {
      flag2 = ~flag2; 
      if(flag2 == 1)
        {
         output_high(aquecedor);
         printf(lcd_escreve,"\f  Aquecedor ON ");
         delay_ms(1000);
        } 
      else if(flag2 == 0)
             {
              output_low(aquecedor);
              lcd_escreve("\f  Aquecedor OFF ");
              delay_ms(1000);
             }
     }
      
    //delay_ms(500);
    //lcd_pos_xy(3,2);
    //printf(lcd_escreve,"Temp : \%fﬂC ",temperatura); 

    
   if(!input(botao2))
      {
        delay_ms(500);
        flag3 = flag3 +1;
      }
   if(flag3 == 1)
          {
           lcd_escreve("\ Set. Tmax, Tmin ");
           if(input(botao4))                          //como setup de Tmax
              {
                delay_ms(200);
				Tmax++;
                if(Tmax > 150) Tmax = 0;
		      }
           if(!input(botao3))                          //como setup de Tmin
              {
                delay_ms(200);
				Tmin++;
                if(Tmin > 150) Tmin = 0;
		      }
              lcd_pos_xy(1,2);
              printf(lcd_escreve,"TM:\%02uﬂC  Tm:\%02uﬂC",Tmax, Tmin);
          return;	  
		  }
    if(flag3 == 2) 
           { 
             lcd_escreve("\f");
             lcd_pos_xy(7,1);
             lcd_escreve("Seted");
             delay_ms(1000);
             flag3 = 0;
		   }
		   
    

    ciclo2 = ((((long)1023/(Tmax-Tmin))*temperatura)-(((long)1023/(Tmax-Tmin))*Tmin));
    
    if(ciclo2<0) ciclo2 = 0;
    if(ciclo2>1023) ciclo2 = 1023;

    set_pwm1_duty(ciclo2);
   
    lcd_pos_xy(1,1);
    lcd_escreve("<Temp. control.>");
    delay_ms(500);
    lcd_pos_xy(2,2);
    printf(lcd_escreve,"Temp:  \%fﬂC ",temperatura); 

   return;
}
