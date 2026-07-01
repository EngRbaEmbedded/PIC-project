#if defined(__PCM__)
#include <16F877A.h>
#use delay(clock=4000000)
#fuses XT,NOWDT,NOPROTECT,NOLVP,DEBUG,PUT,NOBROWNOUT,NOCPD,NOWRT
#define button pin_B0
#define start_rotation pin_C5   
#define botao_inc pin_b1
#define botao_dec pin_b2
#priority timer2, int_ext                                                     
#include <lcd.c>
#use standard_io (A)
#use standard_io (B)
#use standard_io (C)
#use standard_io (D)
#use standard_io (E)


//-----------------------------------------------------------------------------------------------------------------------------------------------------------

unsigned int  state_main, old_state_main;
int16 rpm, counter, time;
int16  cont = 0, cont2 = 255;
float fq;

//All Ford signals already are inverted

BYTE const POSITIONS1[144]={ 0b0010,//0 start here   00 nao usa.........1 = phase, 0 = rotation (FORD DURATEC)
                             0b0011,//1
                             0b0010,//2
                             0b0011,//3
                             0b0010,//4
                             0b0011,//5
                             0b0010,//6
                             0b0011,//7
                             0b0010,//8
                             0b0001,//9  phase
                             0b0000,//10 phase
                             0b0001,//11 phase
                             0b0010,//12 
                             0b0011,//13
                             0b0010,//14
                             0b0011,//15
                             0b0010,//16
                             0b0011,//17
                             0b0010,//18
                             0b0011,//19
                             0b0010,//20
                             0b0011,//21
                             0b0010,//22
                             0b0011,//23
                             0b0010,//24
                             0b0011,//25
                             0b0010,//26
                             0b0011,//27
                             0b0010,//28
                             0b0011,//29
                             0b0010,//30
                             0b0011,//31
                             0b0010,//32
                             0b0001,//33 phase
                             0b0000,//34 phase
                             0b0001,//35 phase
                             0b0010,//36
                             0b0011,//37
                             0b0010,//38
                             0b0011,//39
                             0b0010,//40
                             0b0011,//41
                             0b0010,//42
                             0b0011,//43
                             0b0010,//44
                             0b0001,//45 phase
                             0b0000,//46 phase
                             0b0001,//47 phase
                             0b0010,//48
                             0b0011,//49
                             0b0010,//50
                             0b0011,//51
                             0b0010,//52
                             0b0011,//53
                             0b0010,//54
                             0b0011,//55
                             0b0010,//56
                             0b0011,//57
                             0b0010,//58
                             0b0011,//59
                             0b0010,//60
                             0b0011,//61
                             0b0010,//62
                             0b0011,//63
                             0b0010,//64
                             0b0011,//65
                             0b0010,//66
                             0b0011,//67
                             0b0010,//68
                             0b0001,//69 phase-tooth
                             0b0001,//70 phase-tooth
                             0b0001,//71 phase-tooth
                             0b0010,//72
                             0b0011,//73
                             0b0010,//74
                             0b0011,//75
                             0b0010,//76
                             0b0011,//77
                             0b0010,//78
                             0b0011,//79
                             0b0010,//80
                             0b0001,//81 phase
                             0b0000,//82 phase
                             0b0001,//83 phase
                             0b0010,//84
                             0b0011,//85
                             0b0010,//86
                             0b0011,//87
                             0b0010,//88
                             0b0011,//89
                             0b0010,//90
                             0b0011,//91
                             0b0010,//92
                             0b0011,//93
                             0b0010,//94
                             0b0011,//95
                             0b0010,//96
                             0b0011,//97
                             0b0010,//98
                             0b0011,//99
                             0b0010,//100
                             0b0011,//101
                             0b0010,//102
                             0b0011,//103
                             0b0010,//104
                             0b0011,//105
                             0b0010,//106
                             0b0011,//107
                             0b0010,//108
                             0b0011,//109
                             0b0010,//110
                             0b0011,//111
                             0b0010,//112
                             0b0011,//113
                             0b0010,//114
                             0b0011,//115
                             0b0010,//116
                             0b0001,//117 phase
                             0b0000,//118 phase
                             0b0001,//119 phase
                             0b0010,//120
                             0b0011,//121
                             0b0010,//122
                             0b0011,//123
                             0b0010,//124
                             0b0011,//125
                             0b0010,//126
                             0b0011,//127
                             0b0010,//128
                             0b0011,//129
                             0b0010,//130
                             0b0011,//131
                             0b0010,//132
                             0b0011,//133
                             0b0010,//134
                             0b0011,//135
                             0b0010,//136
                             0b0011,//137
                             0b0010,//138
                             0b0011,//139
                             0b0010,//140
                             0b0011,//141  -phase-tooth
                             0b0011,//142  -phase-tooth
                             0b0011};//143 -phase-tooth
                            
//-----------------------------------------------------------------------------------------------------------------------------------------------------------

BYTE const POSITIONS2[144]={ 0b0010,//0 start here   00 nao usa.........1 = phase, 1 = rotation (FORD SIGMA)
                             0b0011,//1
                             0b0010,//2
                             0b0011,//3
                             0b0000,//4  phase
                             0b0001,//5  phase
                             0b0000,//6  phase
                             0b0001,//7  phase
                             0b0000,//8  phase
                             0b0001,//9  phase
                             0b0000,//10 phase
                             0b0001,//11 phase
                             0b0000,//12 phase
                             0b0001,//13 phase
                             0b0000,//14 phase
                             0b0001,//15 phase
                             0b0000,//16 phase
                             0b0001,//17 phase
                             0b0000,//18 phase
                             0b0001,//19 phase
                             0b0000,//20 phase
                             0b0001,//21 phase
                             0b0000,//22 phase
                             0b0001,//23 phase
                             0b0000,//24 phase
                             0b0001,//25 phase
                             0b0010,//26 
                             0b0011,//27
                             0b0010,//28
                             0b0011,//29
                             0b0010,//30
                             0b0011,//31
                             0b0010,//32
                             0b0011,//33 
                             0b0010,//34 
                             0b0011,//35 
                             0b0010,//36
                             0b0011,//37
                             0b0010,//38
                             0b0011,//39
                             0b0010,//40
                             0b0011,//41
                             0b0010,//42
                             0b0011,//43
                             0b0010,//44
                             0b0011,//45 
                             0b0010,//46 
                             0b0011,//47 
                             0b0010,//48
                             0b0011,//49
                             0b0010,//50
                             0b0011,//51
                             0b0010,//52
                             0b0011,//53
                             0b0010,//54
                             0b0011,//55
                             0b0010,//56
                             0b0011,//57
                             0b0010,//58
                             0b0011,//59
                             0b0010,//60
                             0b0011,//61
                             0b0010,//62
                             0b0011,//63
                             0b0010,//64
                             0b0011,//65
                             0b0010,//66
                             0b0011,//67
                             0b0010,//68
                             0b0011,//69  -phase-tooth
                             0b0011,//70  -phase-tooth
                             0b0011,//71  -phase-tooth
                             0b0010,//72
                             0b0011,//73
                             0b0010,//74
                             0b0011,//75
                             0b0010,//76
                             0b0011,//77
                             0b0010,//78
                             0b0011,//79
                             0b0010,//80
                             0b0011,//81 
                             0b0010,//82 
                             0b0011,//83 
                             0b0010,//84
                             0b0011,//85
                             0b0010,//86
                             0b0011,//87
                             0b0010,//88
                             0b0011,//89
                             0b0010,//90
                             0b0011,//91
                             0b0010,//92
                             0b0011,//93
                             0b0010,//94
                             0b0011,//95
                             0b0010,//96
                             0b0011,//97
                             0b0010,//98
                             0b0011,//99
                             0b0010,//100
                             0b0011,//101
                             0b0010,//102
                             0b0011,//103
                             0b0010,//104
                             0b0011,//105
                             0b0010,//106
                             0b0011,//107
                             0b0010,//108
                             0b0011,//109
                             0b0010,//110
                             0b0011,//111
                             0b0010,//112
                             0b0011,//113
                             0b0010,//114
                             0b0011,//115
                             0b0010,//116
                             0b0011,//117 
                             0b0010,//118 
                             0b0011,//119 
                             0b0010,//120
                             0b0011,//121
                             0b0010,//122
                             0b0011,//123
                             0b0010,//124
                             0b0011,//125
                             0b0010,//126
                             0b0011,//127
                             0b0010,//128
                             0b0011,//129
                             0b0010,//130
                             0b0011,//131
                             0b0010,//132
                             0b0011,//133
                             0b0010,//134
                             0b0011,//135
                             0b0010,//136
                             0b0011,//137
                             0b0010,//138
                             0b0011,//139
                             0b0010,//140
                             0b0011,//141  -phase-tooth
                             0b0011,//142  -phase-tooth
                             0b0011};//143 -phase-tooth

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

void readbutton();
void FORD_DURATEC_ENGINE();
void FORD_SIGMA_ENGINE();

//PROGRAMA PRINCIPAL----------------------------------------------------------------------------------------------------------------------------------------

//INTERRUPTS
//----------------------------------------------------------------------------------------------------------------------------------------------------------

#int_timer2
void timer2_isr(void)
{   
     if(!input(start_rotation))
     {
      if(state_main == 1)
      {
      output_E ((POSITIONS1[ counter++ ]));
      if (counter == 144) counter = 0;
      }
      if(state_main == 2)
      {
      output_E ((POSITIONS2[ counter++ ]));
      if (counter == 144) counter = 0;
      }
     }
}

//----------------------------------------------------------------------------------------------------------------------------------------------------------

#int_ext                                                                         //INTERRUPCAO PARA PUSHBUTTON
void ext_isr(void)
{  
   time = 0;
   while(!(input(button)))
        {
         time = time + 1;
        }
   if(time > 1000)                                                               //DEBONCE PARA FILTRAGEM DO BOTAO
     {
      state_main = state_main + 1;
     }
      time = 0;
}   

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

void main(void)
{
//SETUPS----------------------------------------------------------------------------------------------------------------------------------------------------
   output_e(0b0011);
   
   lcd_init();

   enable_interrupts(int_timer2);

   enable_interrupts(INT_EXT);                                                  //USO DA INTERRUPCAO PELO PUSHBUTTON

   ext_int_edge(0, H_TO_L);                                                     //INTERRUPCAO DO TIMER 0 PELO BOTAO NA BORDA DE DESCIDA
   
   enable_interrupts(GLOBAL);                                                   //HABILITA A INTERRUPCAO GLOBAL

//---------------------------------------------------------------------------------------------------------------------------------------------------------- 
   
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
                case 1 : FORD_DURATEC_ENGINE();
                break;
                case 2 : FORD_SIGMA_ENGINE();
                break;
                case 3 : state_main = 1;
                break;
               }   
     }   
}

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

void FORD_DURATEC_ENGINE()
{
    if (!(old_state_main == 1))
     {
      delay_us(50);
      lcd_putc("\f>FORD DUR ENGINE \n<<< ME17.0.2 >>>");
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
//----------------------------------------------------------------------------------------------------------------------------------------------------------

void FORD_SIGMA_ENGINE()
{
    if (!(old_state_main == 2))
     {
      delay_us(50);
      lcd_putc("\f>FORD SIG ENGINE \n<<< ME17.0.2 >>>");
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
      old_state_main = 2;
      return;
}

//----------------------------------------------------------------------------------------------------------------------------------------------------------
