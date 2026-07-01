//#define 877A
//#define 887
#define 4520

#if defined 877A
#include<16F877A.h>
#fuses HS, NOWDT, PUT,BROWNOUT, NOLVP  //Configuração dos bits de controle

#elif defined 887
#include<16F887.h>
#fuses INTRC_IO, NOWDT, PUT, BROWNOUT, NOLVP

#elif defined 4520 
#include<18F4520.h>               //Inclusão do arquivo header (*.h)  para o
                                  //microcontrolador utilizado
#fuses INTRC_IO, NOWDT, PUT, BROWNOUT, NOLVP

#endif

#use delay (clock=8000000)        //Definição da frequência do cristal para cálculo 
                                  //..dos delays


#include "LCD8B.c"

int sec=0; 
int min=0; 
int hour=0; 
int1 tck=false; 

#int_TIMER1 
void  TIMER1_isr(void) 
{ 
  set_timer1(32768);             //Retoma o valor inicial para o Timer 1    
  tck=true;                      //Faz tck = true
} 


void main(){
    
enable_interrupts(INT_TIMER1);   //Habilita interrupção do Timer 1

/*Incremento por evento externo
  Habilitado oscilador externo nos pinos RC0 (T1OSO) e RC1 (T1OSI)
  Prescaler 1:1*/
setup_timer_1(T1_EXTERNAL|T1_DIV_BY_1|T1_CLK_OUT); 
enable_interrupts(GLOBAL);       //Habilita interrupção global

set_timer1(32768);               //cada clock = 1 incremento
   
lcd_ini();                       //Inicia LCD

//Escreve mensagem na linha 1 do LCD
printf(lcd_escreve,"\f   RTC TIMER1");
//Escreve as horas na linha 2 do LCD
printf(lcd_escreve,"\n    %02u:%02u:%02u  ", hour,min,sec); 
                      
while(true)
   { 
      if (!Input(PIN_B0))        //Se pressionado botão INT0/RB0
         {
         min++;                  //Incrementa a variável min
         if (min>59) min = 0;    //se variável min > 59 -> min = 0
         delay_ms(200);          //atraso de 200ms
         //Escreve a alteração na linha 2 do LCD
         printf(lcd_escreve,"\n    %02u:%02u:%02u  ", hour,min,sec); 
         }
      if (!Input(PIN_B1))        //Se pressionado botão INT1/RB1
         { 
         hour++;                 //Incrementa variável hour
         if (hour>23) hour = 0;  //Se variável hour > 23 -> hour = 0
         delay_ms(200);          //Atraso de 200ms
         //Escreve a alteração na linha 2 do LCD
         printf(lcd_escreve,"\n    %02u:%02u:%02u  ",hour,min,sec); 
         }
  
      if(tck==true)              //Se tck = true (ocorreu o tempo de 1 segundo)
         { 
          sec++;                 //Incrementa a variável sec
  
          if (sec>59)            //Se a variável sec > 59
                { 
                sec=0;           //Faz sec = 0
                min++;           //Incrementa a variável min
                if(min>59)       //Se a variável min > 59
                     { 
                     min=0;      //Faz min = 0
                     hour++;     //Incrementa a variável hour
                     if(hour>23) hour=0; //Se hou > 23, faz hour = 0 
                      } 
                 } 
          //Escreve a atualização da hora a cada 1 segundo            
          printf(lcd_escreve,"\n    %02u:%02u:%02u  ",hour,min,sec);
          tck=false;             //Faz tck = false; 
          } 
     } 
} 
                    


