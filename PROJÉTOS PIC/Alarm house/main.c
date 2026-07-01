#include "main.h" //.....
#include "LCD8B.c" //......


//Variables and Function declaration---------------------------------------------------------------------------------------
boolean b = 0, d = 0, flag1 = 0, flag2 = 1, flag3 = 0, flagA = 0, flagB = 0, flagC = 0, flagG = 0;
int8 a = 0, c = 0, f = 0, e = 0, flash = 0, g = 0, ndisc1 = 0, num = 0, num1 = 8, num2 = 8, num3 = 10, num4 = 8, num5 = 4, num6 = 9, num7 = 1, num8 = 5, ndisc;
int8 selection = 0, debounce = 0, debounceB = 0, debounceC = 0, debounceD = 0, debounceE = 0, debounceF = 0;

void startcall(void);
void armed(void);
void disarmed(void);
void monitor(void);

//--------------------------------------Interrupts--------------------------------------------------------------------------
//Rotation / Phase----------------------------------------------------------------------------------------------------------

#int_TIMER1
void  TIMER1_isr(void) 
{   if(a > 6)a = 0, b = ~b, output_bit(pin_A0, b), g++;
    if(g == 7) g = 0;   
	a++;
}

#int_TIMER2
void  TIMER2_isr(void) 
{
 if(flag1 == 0)
 {
  f++;
  c++;
  if(c == 2) c = 0, d = ~d; 
  if(f == 200)flag1 == 1, d = 0, flag2 = 0, f = 0; 
 }
 if(flag2 == 0)
 {
  e++, d = 0;
  if(e == 200)flag2 = 1, flag1 = 0; 
 }
 output_bit(pin_A1, d);	
}

#int_EXT
void  EXT_isr(void) 
{
    debounce++;
    if(debounce == 2) selection++, debounce = 0;
    if(selection > 3) selection = 1;
    disable_interrupts(INT_EXT2);
    disable_interrupts(INT_TIMER1);
    disable_interrupts(INT_TIMER2);																				//Butt B0
}


#int_EXT2
void  EXT2_isr(void) 
{
	flash++;																						//Butt B2
    if(flash == 7) flash = 0;
}


//Setup---------------------------------------------------------------------------------------------------------------------

void main()
{
   setup_timer_0(RTCC_INTERNAL|RTCC_8_bit);			//To read any time. 64us overflow, 0.2us resolution

   setup_timer_1(T1_INTERNAL|T1_DIV_BY_8);			//To pulse flash. 131ms overflow, 2.0us resolution
   
   setup_timer_2(T2_DIV_BY_16,249,1);               //To alarm and tell, 1us overflow /(1/16000000)*4*16*250= 1KHz = 1ms					

   //enable_interrupts(INT_TIMER1);					//To pulse flash and tel signal

   //enable_interrupts(INT_TIMER2);					//To sound 

   enable_interrupts(INT_EXT);						//To wire pulse less

   //enable_interrupts(INT_EXT2);						//To input pulse less

   enable_interrupts(GLOBAL);						//Start all interrupts

   printf(lcd_escreve,"\f");						//Clear display

//Apresentation-------------------------------------------------------------------------------------------------------------

 printf(lcd_escreve,"\f    RBA Alarm   \n       V01    ");
 delay_ms(2000);
 printf(lcd_escreve,"\f Option  Select ");
 delay_ms(2000);
 printf(lcd_escreve,"\n1Mon. 2Arm. 3Dis.");
 delay_ms(2000);
 
//Start---------------------------------------------------------------------------------------------------------------------

	while(true)                                                                          
	{ 
     switch(selection)                                    
     {
      case 1 : monitor();
      break;
      case 2 : armed();
      break;
      case 3 : disarmed();
      break;
     }  
    }
}
//Functions-----------------------------------------------------------------------------------------------------------------

void monitor()
{
  if(flagA == 0)
  {
  //enable_interrupts(INT_TIMER1);
  //enable_interrupts(INT_EXT2);
  printf(lcd_escreve,"\f       01       ");
  delay_ms(1000);
  printf(lcd_escreve,"\f     Monitor    \n     System.    ");
  delay_ms(1000);
  flagA = 1;
  } 

 if(!input(PIN_B4))
 {
  debounceB++;
  if(debounceB == 1)
  {
  printf(lcd_escreve,"\f Mov.em Quarto \n Cameras Ativas ");
  delay_ms(1000);
  printf(lcd_escreve,"\f ");
  delay_ms(1000);
  debounceB = 0;
  }
 }
 else flagA = 0;

 if(!input(PIN_B5))
 {
  debounceC++;
  if(debounceC == 1)
  {
  printf(lcd_escreve,"\f  Mov. em Sala  \n Cameras Ativas ");
  delay_ms(1000);
  printf(lcd_escreve,"\f ");
  delay_ms(1000);
  debounceC = 0;
  }
 }
 else flagA = 0;

 if(!input(PIN_B6))
 {
  debounceD++;
  if(debounceD == 1)
  {
  output_high(PIN_A2);
  printf(lcd_escreve,"\f Mov.em Quintal \n Cameras Ativas ");
  delay_ms(1000);
  printf(lcd_escreve,"\f ");
  delay_ms(1000);
  debounceD = 0;
  }
 }
 else output_low(PIN_A2), flagA = 0;

 if(!input(PIN_B7))
 {
  debounceE++;
  if(debounceE == 1)
  {
  output_high(PIN_A3);
  printf(lcd_escreve,"\f Mov.em Garage \n Cameras Ativas ");
  delay_ms(1000);
  printf(lcd_escreve,"\f ");
  delay_ms(1000);
  debounceE = 0;
  }
 } 
 else output_low(PIN_A3), flagA = 0;

 if(!input(PIN_B1))
 {
  debounceF++;
  if(debounceF == 1)
  {
  output_high(PIN_A4);
  printf(lcd_escreve,"\f Mov.em Escada \n Cameras Ativas ");
  delay_ms(1000);
  printf(lcd_escreve,"\f ");
  delay_ms(1000);
  debounceF = 0;
  }
 } 
 else output_low(PIN_A4), flagA = 0;

 if(flash != g)
 {
  printf(lcd_escreve,"\f Cerca  cortada  \n Cameras Ativas ");
  delay_ms(1000);
  printf(lcd_escreve,"\f ");
  delay_ms(1000);
 }
 else flagA = 0;
 return;
}

//--------------------------------------------------------------------------------------------------------------------------

void disarmed()
{
 if(flagB == 0)
  {
  disable_interrupts(INT_EXT2);
  disable_interrupts(INT_TIMER1);
  disable_interrupts(INT_TIMER2);
  printf(lcd_escreve,"\f       03       ");
  delay_ms(1000);
  printf(lcd_escreve,"\f    Desarmed    \n     System    ");
  delay_ms(1000);
  flagB = 1;
  } 
 return;
}

//--------------------------------------------------------------------------------------------------------------------------


void startcall()
{
 if(flagG == 0)
 {
  delay_ms(5000), flagG = 1;
 }
 if(flag3 == 0)
 {
  num++;      
  if(num == 1) ndisc = num1;
  if(num == 2) ndisc = num2;
  if(num == 3) ndisc = num3;
  if(num == 4) ndisc = num4;
  if(num == 5) ndisc = num5;
  if(num == 6) ndisc = num6;
  if(num == 7) ndisc = num7;
  if(num == 8) ndisc = num8, flag3 = 1, num = 0;
        
  for(ndisc1 = 1; ndisc1 <= ndisc; ndisc1++)
  {
   output_high(PIN_C1);
   delay_ms(30);
   output_low(PIN_C1);
   delay_ms(60);
  }
  delay_ms(100);
 }
}        
       
void armed()
{

 if(flagC == 0)
  {
  enable_interrupts(INT_TIMER1);
  enable_interrupts(INT_TIMER2);
  enable_interrupts(INT_EXT2);
  printf(lcd_escreve,"\f       02       ");
  delay_ms(1000);
  printf(lcd_escreve,"\f     Active     \n     System     ");
  delay_ms(1000);
  flagC = 1;
  } 

 if((input(PIN_B4))||(input(PIN_B5))||(input(PIN_B6))||(input(PIN_B7))||(input(PIN_B1))||(flash != g))
 {
  startcall();
  monitor();
 }
}
















  








