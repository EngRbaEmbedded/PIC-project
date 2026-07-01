#if defined(__PCM__)
#include <16F877A.h>
#use delay(clock=4000000)
#fuses XT,NOWDT,NOPROTECT,NOLVP,DEBUG,PUT,NOBROWNOUT,NOCPD,NOWRT
#define start_rotation pin_C5   
#define botao_inc pin_b1
#define botao_dec pin_b2
#priority timer2                                                     
#include <lcd.c>
#use standard_io (A)
#use standard_io (B)
#use standard_io (C)
#use standard_io (D)
#use standard_io (E)


//-----------------------------------------------------------------------------------------------------------------------------------------------------------

unsigned int  state_main, old_state_main;
int16 rpm, counter;
int16  cont = 0, cont2 = 255;
float fq;

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

BYTE const POSITIONS1[24]= { 0b0011,//0 start here   00 nao usa.........0 = phase, 1 = rotation (HONDA)
                             0b0000,//1
                             0b0011,//2 
                             0b0000,//3
                             0b0011,//4 
                             0b0000,//5
                             0b0011,//6 
                             0b0000,//7
                             0b0011,//8 
                             0b0000,//9    
                             0b0011,//10   
                             0b0000,//11    
                             0b0011,//12
                             0b0000,//13
                             0b0011,//14 
                             0b0000,//15
                             0b0011,//16 
                             0b0000,//17
                             0b0010,//18   tooth
                             0b0000,//19   tooth
                             0b0010,//20   tooth
                             0b0000,//21   tooth
                             0b0010,//22   tooth                          
                             0b0000};//23  tooth
//-----------------------------------------------------------------------------------------------------------------------------------------------------------
                            
//-----------------------------------------------------------------------------------------------------------------------------------------------------------

void readbutton();
void MOTO_ENGINE();

//PROGRAMA PRINCIPAL----------------------------------------------------------------------------------------------------------------------------------------

//INTERRUPTS

#int_timer2
void timer2_isr(void)
{    
      counter = 0;
      if(!input(start_rotation))
      {
        while(state_main == 1)
        {
        output_E ((POSITIONS1[ counter++ ]));
        if (counter == 24) counter = 0;
        }
      }
     
}
//----------------------------------------------------------------------------------------------------------------------------------------------------------
   

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

void main(void)
{
//SETUPS-----------------------------------------------------------------------------------------------------------------------------------------------------
   
   output_E(0b0011);
   
   lcd_init();

   enable_interrupts(int_timer2);
   
   enable_interrupts(GLOBAL);                                                   //HABILITA A INTERRUPCAO GLOBAL


//-----------------------------------------------------------------------------------------------------------------------------------------------------------   
   
//ROTINA DE INTRODUCAO NO DISPLAY----------------------------------------------------------------------------------------------------------------------------
   
   lcd_putc("\f > ");
   delay_ms(100);
   lcd_putc("\f >> ");
   delay_ms(100);
   lcd_putc("\f >>> ");
   delay_ms(100);
   lcd_putc("\f  >>> ");
   delay_ms(100);
   lcd_putc("\f H >>> ");
   delay_ms(100);
   lcd_putc("\f SH >>> ");
   delay_ms(100);
   lcd_putc("\f OSCH >>> ");
   delay_ms(100);
   lcd_putc("\f BOSCH >>> ");
   delay_ms(100);
   lcd_putc("\f  BOSCH >>> ");
   delay_ms(100);
   lcd_putc("\f < BOSCH >>> ");
   delay_ms(100);
   lcd_putc("\f << BOSCH >>> ");
   delay_ms(100);
   lcd_putc("\f <<< BOSCH >>> ");
   delay_ms(1300);
   lcd_putc("\f");
   delay_ms(100);
   lcd_putc("\f <<< BOSCH >>> ");
   lcd_putc("\n<<RBLA - CaP1>> ");
   delay_ms(500);
   lcd_putc("\f  <<< BOSCH >>> ");
   lcd_putc("\n <<RBLA - CaP1>> ");
   delay_ms(500);
   lcd_putc("\f <<< BOSCH >>> ");
   lcd_putc("\n<<RBLA - CaP1>> ");
   delay_ms(500);
   lcd_putc("\f  <<< BOSCH >>> ");
   lcd_putc("\n <<RBLA - CaP1>> ");
   delay_ms(500);
   lcd_putc("\fFlex Data Access \n   Version 02 ");
   delay_ms(1300);
   lcd_putc("\fFlex Data Access \n  GS/EAP22-LA ");
   delay_ms(1300);
   lcd_putc("\f       by \n  Rodrigo B.A.");
   delay_ms(1300);
  
//-----------------------------------------------------------------------------------------------------------------------------------------------------------   

   state_main = 1;                                                              //FACILIDADE PARA O APLICADOR SEMPRE INICIANDO DIRETO COM A PRIMEIRA FUNCAO
   old_state_main = 0;                                                          //ZERA ESTA VARIAVEL AQUI

   while(true)                                                                  //LOOP DE VAREDURA DAS FUNCOES
        { 
         switch(state_main)
               {
                case 1 : MOTO_ENGINE();
                break;
               }   
     }   
}

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

void MOTO_ENGINE()
{
    if (!(old_state_main == 1))
     {
      delay_us(50);
      lcd_putc("\f> HONDA ENGINE \n <<<MOTOCYCLE>>>");
     }
      while(!input(botao_inc))
      {
      cont++;
      if (cont == 10) cont = 0, cont2++;
      if(cont2 > 254) cont2 = 255;
      fq = ((float)1/((float)cont2 * 0.000001));                            
      rpm = ((long)fq/1.18);
      delay_ms(10);
      printf(lcd_putc,"\n Setup = %luRPM   ",(long)rpm/4);
      setup_timer_2 ( T2_DIV_BY_16 , cont2 ,2 );
      }
      while(!input(botao_dec))
      {
      cont++;
      if (cont == 10) cont = 0, cont2--;
      if(cont2 < 31) cont2 = 30;
      fq = ((float)1/((float)cont2 * 0.000001));                            
      rpm = ((long)fq/1.18);
      delay_ms(10);
      printf(lcd_putc,"\n Setup = %luRPM   ",(long)rpm/4);
      setup_timer_2 ( T2_DIV_BY_16 , cont2 ,2 );
      }   
      old_state_main = 1;
      return;
}
//-----------------------------------------------------------------------------------------------------------------------------------------------------------

