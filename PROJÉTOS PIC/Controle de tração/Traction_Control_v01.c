#include <16f873A.h>
#use delay(clock=8M)
#include <LCD_4b.c>
#fuses HS, NOWDT, PUT, BROWNOUT, NOWRT, CPD, PROTECT

//--------------------------------------------------------------------------------------------------------------------------------------
 
int count = 0, count1 = 0, butt = 0, FlagA = 0, FlagB = 0;
int16 Period1 = 0, Period2 = 0; 
float Arrast = 0, K = 0, Kmed = 0, Kmed1 = 0, Kmed2 = 0, Kmed3 = 0, Freq_trac_obj = 0, Freq_trac = 0, Freq_ref = 0;
int8 learned = 0,contr1 = 0, contr2 = 0;

//--------------------------------------------------------------------------------------------------------------------------------------

#int_CCP1                                    		  //For Traction frequency
void  CCP1_isr(void) 
{
 disable_interrupts(int_ccp2);
 set_timer1(43);                                      // 65536-(.000030/(4/8000000)) for 30us overflow 65476
 Period1 = CCP_1;
 contr1 = 0;
}

#int_CCP2                                   		  //For Referency frequency
void  CCP2_isr(void) 
{
 disable_interrupts(int_ccp1);
 set_timer1(48);                                      // 65536-(.000030/(4/8000000)) for 30us overflow
 Period2 = CCP_2;
 contr2 = 0;
}

//------------------------------------------------------------------------------------------------------------------------------------

void main()
{
   setup_ccp1(CCP_CAPTURE_RE);
   setup_ccp2(CCP_CAPTURE_RE);
   enable_interrupts(INT_CCP1);
   enable_interrupts(INT_CCP2);
   enable_interrupts(GLOBAL);
   setup_timer_1(T1_INTERNAL);
   lcd_ini();

   lcd_escreve("\fTraction Control \n     System"); 
   delay_ms(1000);
    
   while(true)
     {
   	  enable_interrupts(INT_CCP1);
   	  enable_interrupts(INT_CCP2);
   	  contr1 = contr1+1;
   	  contr2 = contr2+1;
   	  if(contr1 > 20){contr1 = 20, Period1 = 0, Arrast = 0, FlagB = 0;}
   	  if(contr2 > 20){contr2 = 20, Period2 = 0, Arrast = 0, FlagB = 0;}
   
      if(input(PIN_C0))
        {
         butt = 1;
         learned = 1;
         while((butt == 1) && (learned <= 3) && (Period1 > 1) && (Period2 > 1))
            {
             lcd_escreve("\f Learning_Weell");
             delay_ms(500);
             lcd_escreve("\f ");
             delay_ms(500);

             K = Freq_trac/Freq_ref;

             if(learned == 1)
               {
                Kmed1 = K;
               }
             if(learned == 2)
               {
                Kmed2 = K;
               }
             if(learned == 3)
               {
                Kmed3 = K;
               }
             learned = learned + 1;
             FlagA = 0;
             Kmed = (Kmed1+Kmed2+Kmed3)/3;
            }
       }

//-------------------------------------------------------------------------------------------------------------------------------------
  
     if((Kmed > 0) && (learned > 3) && (contr1 < 20) && (contr2 < 20))
       {
        butt = 0;
        if(FlagA == 0)
          {
           lcd_escreve("\f Learning_Weell \n       OK");
           delay_ms(500);
           printf(lcd_escreve,"\n K = %f",Kmed);
           delay_ms(1000);
           lcd_escreve("\fLearningWeell_Ok");
           FlagA = 1;
          }

//--------------------------------------------------------------------------------------------------------------------------------------
      
       Freq_trac_obj = Freq_ref*Kmed*(1+0.02);
       if(Freq_trac <= Freq_trac_obj)                      //Alterar.....................
         {
          Arrast = 0;
         }
       else
         {
          Arrast = (((Freq_trac)/Freq_trac_obj)*100)-100;
         }   
    
//--------------------------------------------------------------------------------------------------------------------------------------
      
       printf(lcd_escreve,"\nArrast:%3.1f%\% <<<",Arrast);
       delay_ms(30);
       lcd_pos_xy(1,1);
       printf(lcd_escreve,"\<%3.2f<%3.2f [KHz]",Freq_trac/1000, Freq_ref/1000);
       delay_ms(30);
       } 

//--------------------------------------------------------------------------------------------------------------------------------------

     if(FlagB == 0){lcd_escreve("\fTraction Control \n  Learned Stop  "), delay_ms(30), FlagB = 1;}
      
//--------------------------------------------------------------------------------------------------------------------------------------

      Freq_trac = (1/(Period1*0.0000005));
      Freq_ref = (1/(Period2*0.0000005));

//--------------------------------------------------------------------------------------------------------------------------------------

     } 
}
