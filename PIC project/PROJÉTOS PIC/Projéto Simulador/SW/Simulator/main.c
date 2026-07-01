#include "main.h" //.....
#include "LCD8B.c" //......


//Variables and Function declaration---------------------------------------------------------------------------------------------------------------

int1 theeth = 0, start = 0, start2 = 1, phase = 0, flag1 = 0, flag2 = 0, flag3 = 0, flag4 = 0, flag5 = 0, flag6 = 0;
int1 flag7 = 0, flag8 = 0, flag9 = 0, flag10 = 0, flag11 = 0, flag12 = 0;
long int  RPM = 0, countN = 0;
unsigned int theethUP = 0, vale_calibrated = 0, rot_calibrated = 0;
unsigned int counter = 0, Nturns = 0;
int16 counter2 = 0, set_counter2 = 0, set1 = 0, set2 = 0, set3 = 0, set4 = 0, set5 = 0, set6 = 0, set7 = 0, set8 = 0;
int16 set9 = 0, set10 = 0, set11 = 0, set12 = 0, set13 = 0, set14 = 0, set15 = 0, set16 = 0, set17 = 0, set18 = 0, timer1, timer2, timer3;
int16 set19 = 0, set20 = 0;
unsigned int countingB = 0, select_B0 = 0, select_B2 = 0, debounce = 0, debounce_B = 0;
signed long int counting = 0;

void PRE_SELECTIONED();
void MAN_SELECTIONED();
void VOLKSWAGEN();
void FIAT();
void NISSAN();
void FORD_DURATEC();
void FORD_SIGMA();
void HYUNDAI();
void GM();

//-----------------------------------------------------------Interrupts----------------------------------------------------------------
//Rotation / Phase---------------------------------------------------------------------------------------------------------------------

#INT_EXT2                                                                      //Pin_B2 Button
void  EXT2_isr(void) 
{
 debounce++;
 if(debounce > 1) select_B2++, debounce = 0;
 if(select_B2 > 7) select_B2 = 1;
}

#INT_EXT                                                                        //Pin_B0 Button
void  EXT_isr(void) 
{
 debounce_B++;
 if(debounce_B > 1) select_B0++, debounce_B = 0; 
 if(select_B0 > 2) select_B0 = 1;
}

#INT_EXT1                                                                       //Pin_B1 rotation
void  EXT1_isr(void) 
{
 //counter2++;

 set_counter2 = Nturns * rot_calibrated * 2;

 if(counter2 == set_counter2) counter2 = 0;  
                                              
 if(counter2 == 3) timer1 = get_timer1();

 if(counter2 == 5) timer2 = get_timer1(), timer3 = timer2 - timer1;

 if(start2 == 1)
  {
   theeth = ~theeth;                                                                       
   if(theeth == 1) theethUP++; 
  } 

 if(TheethUP > (rot_calibrated - vale_calibrated)) start2 = 0, theeth = 0, counter++;

 if(counter == (vale_calibrated*2)) theeth = 0, counter = 0, start2 = 1, theethUP = 0;                              

 counter2++;

 if(counter2 == set1) phase = 1;
 if(counter2 == set2) phase = 0;
 if(counter2 == set3) phase = 1;
 if(counter2 == set4) phase = 0;
 if(counter2 == set5) phase = 1;
 if(counter2 == set6) phase = 0;
 if(counter2 == set7) phase = 1;
 if(counter2 == set8) phase = 0;
 if(counter2 == set9) phase = 1;
 if(counter2 == set10) phase = 0;
 if(counter2 == set11) phase = 1;
 if(counter2 == set12) phase = 0;
 if(counter2 == set13) phase = 1;
 if(counter2 == set14) phase = 0;
 if(counter2 == set15) phase = 1;
 if(counter2 == set16) phase = 0;
 if(counter2 == set17) phase = 1;
 if(counter2 == set18) phase = 0;
 if(counter2 == set19) phase = 1;
 if(counter2 == set20) phase = 0;
 
output_bit(PIN_C0, theeth), output_bit(PIN_C1, phase);

} 

//Setup--------------------------------------------------------------------------------------------------------------------------------

void main(void)
{
 lcd_ini();
 setup_timer_1 ( T1_INTERNAL | T1_DIV_BY_4 );

 ext_int_edge( 1, H_TO_L);

 enable_interrupts(INT_EXT);
 ext_int_edge(H_TO_L);
  
 enable_interrupts(INT_EXT2);
 ext_int_edge( 2, H_TO_L);
                                                                               // Sets up EXT 
 enable_interrupts(GLOBAL);
 printf(lcd_escreve,"\f");

//Apresentation-------------------------------------------------------------------------------------------------------------

 printf(lcd_escreve,"\f Magneti Marelli \n <Auto Sim. V01> ");
 delay_ms(2000);
 printf(lcd_escreve,"\n Serie:  4,7,8,9 ");
 delay_ms(2000);

//Start---------------------------------------------------------------------------------------------------------------------------------

while(true)                                                                          //LOOP DE VAREDURA DAS FUNCOES
    { 
     RPM = 1000000 / timer3;                                                          //RPM = Freq / 0.000001
     countN++;  
     if((countN == 1000) && (flag12 == 1)) 
      {                     
       printf(lcd_escreve,"\nSetup = %luRPM   ", RPM), countN = 0;
       delay_ms(10);
      } 

     if(flag10 == 0)
      {
       delay_ms(100), lcd_escreve("\fPress.1 | 2 time\n> PRE  or  MAN.   "), flag10 = 1;
      }


     switch(select_B0)                                    //BUTT 0
          {
           case 1 : PRE_SELECTIONED();
           switch(select_B2)                                //BUTT 2
               {
                case 1 : VOLKSWAGEN();
                break;
                case 2 : FORD_DURATEC();
                break;
                case 3 : NISSAN();
                break;
                case 4 : FORD_SIGMA();
                break;
                case 5 : HYUNDAI();
                break;
                case 6 : GM();
                break;
                case 7 : FIAT();
                break;
               }   
           break;
           case 2 : MAN_SELECTIONED();
           break;
          }  
   if(!input(PIN_B5)) delay_ms(200), start = ~start; 
   if(start == 1) enable_interrupts(INT_EXT1);
   if (start == 0) disable_interrupts(INT_EXT1), counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0;
    }   
}

//Functions-------------------------------------------------------------------------------------------------------------------

void PRE_SELECTIONED()
   {
    if(flag7 == 0)
     {
      counting = 0;
      vale_calibrated = 0; 
      rot_calibrated = 0;
      Nturns = 0; 
      set1 = 0;
      set2 = 0;
      set3 = 0;
      set4 = 0;
      set5 = 0;
      set6 = 0;
      set7 = 0;
      set8 = 0;
      set9 = 0;
      set10 = 0;
      set11 = 0;
      set12 = 0;
      set13 = 0;
      set14 = 0;
      set15 = 0;
      set16 = 0;
      set17 = 0;
      set18 = 0;
      set19 = 0;
      set20 = 0;
      delay_ms(100),lcd_escreve("\f Pre_configurated \n>Press. COMPANY "), flag7 = 1, flag8 = 0; 
      counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0;
     }
return;           
   } 
       
//----------------------------------------------------------------------------------------------------------------------------
                                    
     void VOLKSWAGEN()                                                              //Volkswagen
        {  
         if(flag1 == 0)
          {
           lcd_escreve("\f RPM_Volkswagen "), flag1 = 1, flag2 = 0, flag3 = 0, flag4 = 0, flag5 = 0, flag6 = 0, flag11 = 0;  
           vale_calibrated = 2; 
           rot_calibrated = 60;
           Nturns = 2; 
           set1 = 33; 
           set2 = 47; 
           set3 = 61;
           set4 = 107;
           set5 = 116;
           set6 = 167;
           set7 = 213;
           set8 = 227;
           set9 = 0;
           set10 = 0; 
           set11 = 0;
           set12 = 0;
           set13 = 0;
           set14 = 0;
           set15 = 0;
           set16 = 0;
           set17 = 0;
           set18 = 0;
           set19 = 0;
           set20 = 0;
           flag12 = 1;
           counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0;
          }
     return;                 
        }

//----------------------------------------------------------------------------------------------------------------------------

     void FORD_DURATEC()                                                         //Ford
        {
         if(flag2 == 0)
          {
           lcd_escreve("\f RPM_Ford Dura "), flag1 = 0, flag2 = 1, flag3 = 0, flag4 = 0, flag5 = 0, flag6 = 0, flag11 = 0;
           vale_calibrated = 2; 
           rot_calibrated = 60;
           Nturns = 2; 
           set1 = 10; 
           set2 = 13; 
           set3 = 34;
           set4 = 37;
           set5 = 46;
           set6 = 49;
           set7 = 70;
           set8 = 73;
           set9 = 82;
           set10 = 85; 
           set11 = 118;
           set12 = 121;
           set13 = 142;
           set14 = 1;
           set15 = 0;
           set16 = 0;
           set17 = 0;
           set18 = 0;
           set19 = 0;
           set20 = 0;
           flag12 = 1;
           counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0;
          }
    return;           
       }

//----------------------------------------------------------------------------------------------------------------------------

    void NISSAN()                                                             //Nissan
       { 
        if(flag3 == 0)
         {
          lcd_escreve("\f   RPM_Nissan    "), flag1 = 0, flag2 = 0, flag3 = 1, flag4 = 0, flag5 = 0, flag6 = 0, flag11 = 0;  
          vale_calibrated = 2; 
          rot_calibrated = 36;
          Nturns = 4;; 
          set1 = 59; 
          set2 = 60; 
          set3 = 71;
          set4 = 72;
          set5 = 83;
          set6 = 84;
          set7 = 131;
          set8 = 132;
          set9 = 143;
          set10 = 144; 
          set11 = 155;
          set12 = 156;
          set13 = 167;
          set14 = 168;
          set15 = 203;
          set16 = 204;
          set17 = 215;
          set18 = 216;
          set19 = 275;
          set20 = 276;
          flag12 = 1;
          counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0;
         }
    return;           
       } 

//----------------------------------------------------------------------------------------------------------------------------

    void FORD_SIGMA()                                                         //Fiat
       {  
        if(flag4 == 0)
         {
          lcd_escreve("\f RPM_Ford Sigma "), flag1 =0, flag2 = 0, flag3 = 0, flag4 = 1, flag5 = 0, flag6 = 0, flag11 = 0;  
          vale_calibrated = 2; 
          rot_calibrated = 60;
          Nturns = 2; 
          set1 = 5; 
          set2 = 27; 
          set3 = 70;
          set4 = 73;
          set5 = 142;
          set6 = 1;
          set7 = 0;
          set8 = 0;
          set9 = 0;
          set10 = 0; 
          set11 = 0;
          set12 = 0;
          set13 = 0;
          set14 = 0;
          set15 = 0;
          set16 = 0;
          set17 = 0;
          set18 = 0;
          set19 = 0;
          set20 = 0;
          flag12 = 1;
          counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0;
         }
    return;               
       }

//----------------------------------------------------------------------------------------------------------------------------

    void HYUNDAI()                                                          //Hyundai
       {  
        if(flag5 == 0)
         {
          lcd_escreve("\f  RPM_Hyundai   "), flag1 = 0, flag2 = 0, flag3 = 0, flag4 = 0, flag5 = 1, flag6 = 0, flag11 = 0;  
          vale_calibrated = 2; 
          rot_calibrated = 60;
          Nturns = 2; 
          set1 = 55; 
          set2 = 116; 
          set3 = 0;
          set4 = 0;
          set5 = 0;
          set6 = 0;
          set7 = 0;
          set8 = 0;
          set9 = 0;
          set10 = 0; 
          set11 = 0;
          set12 = 0;
          set13 = 0;
          set14 = 0;
          set15 = 0;
          set16 = 0;
          set17 = 0;
          set18 = 0;
          set19 = 0;
          set20 = 0;
          flag12 = 1;
          counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0;
         }
    return;                
       }

//----------------------------------------------------------------------------------------------------------------------------

    void GM()                                                              //Gerenal Motors
       { 
        if(flag6 == 0)
         {
          lcd_escreve("\f    RPM_GM   "), flag1 = 0, flag2 = 0, flag3 = 0, flag4 = 0, flag5 = 0, flag6 = 1, flag11 = 0;   
          vale_calibrated = 2; 
          rot_calibrated = 60;
          Nturns = 2; 
          set1 = 61; 
          set2 = 181; 
          set3 = 0;
          set4 = 0;
          set5 = 0;
          set6 = 0;
          set7 = 0;
          set8 = 0;
          set9 = 0;
          set10 = 0; 
          set11 = 0;
          set12 = 0;
          set13 = 0;
          set14 = 0;
          set15 = 0;
          set16 = 0;
          set17 = 0;
          set18 = 0;
          set19 = 0;
          set20 = 0;
          flag12 = 1;
          counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0;
         }
    return;                ;
       }

//----------------------------------------------------------------------------------------------------------------------------

    void FIAT()                                                            //Gerenal Motors
       { 
        if(flag11 == 0)
         {
          lcd_escreve("\f    RPM_FIAT   "), flag1 = 0, flag2 = 0, flag3 = 0, flag4 = 0, flag5 = 0, flag6 = 0, flag11 = 1;   
          vale_calibrated = 2; 
          rot_calibrated = 36;
          Nturns = 2; 
          set1 = 30; 
          set2 = 49; 
          set3 = 84;
          set4 = 102;
          set5 = 120;
          set6 = 156;
          set7 = 0;
          set8 = 0;
          set9 = 0;
          set10 = 0; 
          set11 = 0;
          set12 = 0;
          set13 = 0;
          set14 = 0;
          set15 = 0;
          set16 = 0;
          set17 = 0;
          set18 = 0;
          set19 = 0;
          set20 = 0;
          flag12 = 1;
          counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0;
         }
    return;                  
      }
 
//----------------------------------------------------------------------------------------------------------------------------

void MAN_SELECTIONED()
   {
    if(flag8 == 0)
     {
      counting = 0;
      vale_calibrated = 0; 
      rot_calibrated = 0;
      Nturns = 0; 
      set1 = 0;
      set2 = 0;
      set3 = 0;
      set4 = 0;
      set5 = 0;
      set6 = 0;
      set7 = 0;
      set8 = 0;
      set9 = 0;
      set10 = 0;
      set11 = 0;
      set12 = 0;
      set13 = 0;
      set14 = 0;
      set15 = 0;
      set16 = 0;
      set17 = 0;
      set18 = 0;
      set19 = 0;
      set20 = 0;
      delay_ms(100),lcd_escreve("\f  Manual Setup \n>Config. PHASE  "), flag8 = 1, flag9 = 0, flag12 = 0, countingB = 0, flag7 = 0;
      counter2 = 0, start2 = 1, phase = 0, theeth = 0, counter = 0, theethUP = 0, start = 0;
   }

     if(!input(PIN_B3))delay_ms(100), counting++; if(counting > 255) counting = 0;       //Inc. set value
     if(!input(PIN_B2))delay_ms(100), counting--; if(counting < 0) counting = 255;       //Dec. set value
     if(!input(PIN_B4)) delay_ms(100), countingB++;
     if(countingB == 1) vale_calibrated = counting, printf(lcd_escreve,"\nVale = %u      ", vale_calibrated);
     if(countingB == 2) rot_calibrated = counting, printf(lcd_escreve,"\nNTheeth = %u   ", rot_calibrated);
     if(countingB == 3) Nturns = counting, printf(lcd_escreve,"\nNturns = %u   ", Nturns);
     if(countingB == 4) set1 = counting, printf(lcd_escreve,"\nPhase1UP = %lu   ", set1);
     if(countingB == 5) set2 = counting, printf(lcd_escreve,"\nPhase2DW = %lu   ", set2);
     if(countingB == 6) set3 = counting, printf(lcd_escreve,"\nPhase3UP = %lu   ", set3);
     if(countingB == 7) set4 = counting, printf(lcd_escreve,"\nPhase4DW = %lu   ", set4);
     if(countingB == 8) set5 = counting, printf(lcd_escreve,"\nPhase5UP = %lu   ", set5);
     if(countingB == 9) set6 = counting, printf(lcd_escreve,"\nPhase6DW = %lu   ", set6);
     if(countingB == 10) set7 = counting, printf(lcd_escreve,"\nPhase7UP = %lu   ", set7);
     if(countingB == 11) set8 = counting, printf(lcd_escreve,"\nPhase8DW = %lu   ", set8);
     if(countingB == 12) set9 = counting, printf(lcd_escreve,"\nPhase9UP = %lu   ", set9);
     if(countingB == 13) set10 = counting, printf(lcd_escreve,"\nPhase10DW = %lu   ", set10);
     if(countingB == 14) set11 = counting, printf(lcd_escreve,"\nPhase11UP = %lu   ", set11);
     if(countingB == 15) set12 = counting, printf(lcd_escreve,"\nPhase12DW = %lu   ", set12);
     if(countingB == 16) set13 = counting, printf(lcd_escreve,"\nPhase13UP = %lu   ", set13);
     if(countingB == 17) set14 = counting, printf(lcd_escreve,"\nPhase14DW = %lu   ", set14);
     if(countingB == 18) set15 = counting, printf(lcd_escreve,"\nPhase15UP = %lu   ", set15);
     if(countingB == 19) set16 = counting, printf(lcd_escreve,"\nPhase16DW = %lu   ", set16);
     if(countingB == 20) set17 = counting, printf(lcd_escreve,"\nPhase17UP = %lu   ", set17);
     if(countingB == 21) set18 = counting, printf(lcd_escreve,"\nPhase18DW = %lu   ", set18);
     if(countingB == 22) set19 = counting, printf(lcd_escreve,"\nPhase19DW = %lu   ", set19);
     if(countingB == 23) set20 = counting, printf(lcd_escreve,"\nPhase20DW = %lu   ", set20);
     if(countingB > 23) countingB = 1;
return;
    }
























  








