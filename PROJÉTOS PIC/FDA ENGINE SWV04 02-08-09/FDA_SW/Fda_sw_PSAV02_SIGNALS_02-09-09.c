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

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

BYTE const POSITIONS1[120]={ 0b0001,//0 start here   00 nao usa.........0 = phase, 1 = rotation (PSA)
              0b0000,//1
              0b0001,//2 
              0b0000,//3
              0b0001,//4 
              0b0000,//5
              0b0001,//6 
              0b0000,//7
              0b0001,//8 
              0b0000,//9
              0b0001,//10 
              0b0000,//11
              0b0001,//12
              0b0000,//13
              0b0001,//14
              0b0000,//15
              0b0001,//16
              0b0000,//17
              0b0001,//18 
              0b0000,//19
              0b0001,//20
              0b0000,//21
              0b0001,//22
              0b0000,//23
              0b0001,//24
              0b0000,//25
              0b0001,//26 
              0b0000,//27
              0b0001,//28
              0b0000,//29
              0b0001,//30
              0b0000,//31
              0b0001,//32
              0b0000,//33
              0b0001,//34 
              0b0000,//35
              0b0001,//36
              0b0000,//37
              0b0001,//38
              0b0000,//39
              0b0001,//40
              0b0000,//41
              0b0001,//42 
              0b0000,//43
              0b0001,//44
              0b0000,//45
              0b0001,//46
              0b0000,//47
              0b0001,//48
              0b0000,//49
              0b0001,//50 
              0b0000,//51
              0b0001,//52
              0b0000,//53
              0b0001,//54
              0b0000,//55
              0b0001,//56
              0b0000,//57
              0b0001,//58 
              0b0000,//59
              0b0001,//60
              0b0000,//61
              0b0001,//62
              0b0000,//63
              0b0001,//64
              0b0000,//65
              0b0001,//66 
              0b0000,//67
              0b0001,//68
              0b0000,//69
              0b0001,//70
              0b0000,//71
              0b0001,//72
              0b0000,//73
              0b0001,//74 
              0b0000,//75
              0b0001,//76
              0b0000,//77
              0b0001,//78
              0b0000,//79
              0b0001,//80
              0b0000,//81
              0b0001,//82 
              0b0000,//83
              0b0001,//84
              0b0000,//85
              0b0001,//86
              0b0000,//87
              0b0001,//88
              0b0000,//89
              0b0001,//90 
              0b0000,//91
              0b0001,//92
              0b0000,//93
              0b0001,//94
              0b0000,//95
              0b0001,//96
              0b0000,//97
              0b0001,//98 
              0b0000,//99
              0b0001,//100
              0b0000,//101
              0b0001,//102
              0b0000,//103
              0b0001,//104
              0b0000,//105
              0b0001,//106 
              0b0000,//107
              0b0001,//108
              0b0000,//109
              0b0001,//110
              0b0000,//111
              0b0001,//112
              0b0000,//113
              0b0001,//114 
              0b0000,//115 tooth
              0b0000,//116 tooth
              0b0000,//117 tooth
              0b0000,//118 tooth
              0b0000};//119 tooth

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

BYTE const POSITIONS2[240]={ 0b0001,//0 start here   00 nao usa.........0 = phase, 1 = rotation (PSA 0º)
              0b0000,//1
              0b0001,//2 
              0b0000,//3
              0b0001,//4 
              0b0000,//5
              0b0001,//6 
              0b0000,//7
              0b0001,//8 
              0b0000,//9
              0b0001,//10 
              0b0000,//11
              0b0001,//12
              0b0000,//13
              0b0001,//14
              0b0000,//15
              0b0001,//16
              0b0000,//17
              0b0001,//18 
              0b0000,//19
              0b0001,//20
              0b0000,//21
              0b0001,//22
              0b0000,//23
              0b0001,//24
              0b0000,//25
              0b0011,//26 phase 
              0b0010,//27 phase
              0b0011,//28 phase
              0b0010,//29 phase
              0b0011,//30 phase
              0b0010,//31 phase
              0b0011,//32 phase
              0b0010,//33 phase
              0b0011,//34 phase
              0b0010,//35 phase
              0b0011,//36 phase
              0b0010,//37 phase
              0b0011,//38 phase
              0b0010,//39 phase
              0b0011,//40 phase
              0b0000,//41
              0b0001,//42 
              0b0000,//43
              0b0001,//44
              0b0000,//45
              0b0001,//46
              0b0000,//47
              0b0001,//48
              0b0000,//49
              0b0001,//50 
              0b0000,//51
              0b0001,//52
              0b0010,//53 phase
              0b0011,//54 phase
              0b0010,//55 phase
              0b0011,//56 phase
              0b0010,//57 phase
              0b0011,//58 phase
              0b0010,//59 phase
              0b0011,//60 phase
              0b0010,//61 phase
              0b0011,//62 phase
              0b0010,//63 phase
              0b0011,//64 phase
              0b0010,//65 phase
              0b0011,//66 phase
              0b0010,//67 phase
              0b0011,//68 phase
              0b0010,//69 phase
              0b0011,//70 phase
              0b0010,//71 phase
              0b0011,//72 phase
              0b0010,//73 phase
              0b0011,//74 phase
              0b0010,//75 phase
              0b0011,//76 phase
              0b0010,//77 phase
              0b0011,//78 phase
              0b0010,//79 phase
              0b0011,//80 phase
              0b0010,//81 phase
              0b0011,//82 phase
              0b0010,//83 phase
              0b0011,//84 phase
              0b0010,//85 phase
              0b0011,//86 phase
              0b0010,//87 phase
              0b0011,//88 phase
              0b0010,//89 phase
              0b0011,//90 phase
              0b0010,//91 phase
              0b0011,//92 phase
              0b0010,//93 phase
              0b0011,//94 phase
              0b0010,//95 phase
              0b0011,//96 phase
              0b0010,//97 phase
              0b0011,//98 phase
              0b0010,//99 phase
              0b0011,//100 phase
              0b0000,//101
              0b0001,//102
              0b0000,//103
              0b0001,//104
              0b0000,//105
              0b0001,//106 
              0b0000,//107
              0b0001,//108
              0b0000,//109
              0b0001,//110
              0b0000,//111
              0b0001,//112
              0b0010,//113 phase
              0b0011,//114 phase
              0b0010,//115 tooth phase
              0b0010,//116 tooth phase
              0b0010,//117 tooth phase
              0b0010,//118 tooth phase
              0b0010,//119 tooth phase
              0b0011,//120 phase
              0b0010,//121 phase
              0b0011,//122 phase
              0b0010,//123 phase
              0b0011,//124 phase
              0b0010,//125 phase
              0b0011,//126 phase
              0b0010,//127 phase
              0b0011,//128 phase
              0b0010,//129 phase
              0b0011,//130 phase
              0b0010,//131 phase
              0b0011,//132 phase
              0b0010,//133 phase
              0b0011,//134 phase
              0b0010,//135 phase
              0b0011,//136 phase
              0b0010,//137 phase
              0b0011,//138 phase
              0b0010,//139 phase
              0b0011,//140 phase
              0b0010,//141 phase
              0b0011,//142 phase
              0b0010,//143 phase
              0b0011,//144 phase
              0b0010,//145 phase
              0b0011,//146 phase
              0b0010,//147 phase
              0b0011,//148 phase
              0b0010,//149 phase
              0b0011,//150 phase
              0b0010,//151 phase
              0b0011,//152 phase
              0b0010,//153 phase
              0b0011,//154 phase
              0b0010,//155 phase
              0b0011,//156 phase
              0b0010,//157 phase
              0b0011,//158 phase
              0b0010,//159 phase
              0b0011,//160 phase
              0b0000,//161
              0b0001,//162
              0b0000,//163
              0b0001,//164
              0b0000,//165
              0b0001,//166
              0b0000,//167
              0b0001,//168
              0b0000,//169
              0b0001,//170
              0b0000,//171
              0b0001,//172
              0b0000,//173
              0b0001,//174
              0b0000,//175
              0b0001,//176
              0b0000,//177
              0b0001,//178
              0b0000,//179
              0b0001,//180
              0b0000,//181
              0b0001,//182
              0b0000,//183
              0b0001,//184
              0b0000,//185
              0b0001,//186
              0b0000,//187
              0b0001,//188
              0b0000,//189
              0b0001,//190
              0b0000,//191
              0b0001,//192
              0b0000,//193
              0b0001,//194
              0b0000,//195
              0b0001,//196
              0b0000,//197
              0b0001,//198
              0b0000,//199
              0b0001,//200
              0b0000,//201
              0b0001,//202
              0b0000,//203
              0b0001,//204
              0b0000,//205
              0b0011,//206 phase
              0b0010,//207 phase
              0b0011,//208 phase
              0b0010,//209 phase
              0b0011,//210 phase
              0b0010,//211 phase
              0b0011,//212 phase
              0b0010,//213 phase
              0b0011,//214 phase
              0b0010,//215 phase
              0b0011,//216 phase
              0b0010,//217 phase
              0b0011,//218 phase
              0b0010,//219 phase
              0b0011,//220 phase
              0b0000,//221
              0b0001,//222
              0b0000,//223
              0b0001,//224
              0b0000,//225
              0b0001,//226 
              0b0000,//227
              0b0001,//228
              0b0000,//229
              0b0001,//230
              0b0000,//231
              0b0001,//232
              0b0000,//233
              0b0001,//234 
              0b0000,//235  tooth
              0b0000,//236  tooth
              0b0000,//237  tooth
              0b0000,//238  tooth
              0b0000};//239 tooth
                            
//-----------------------------------------------------------------------------------------------------------------------------------------------------------

BYTE const POSITIONS3[240]={ 0b0001,//0 start here   00 nao usa.........0 = phase, 1 = rotation (PSA 50º)
              0b0000,//1
              0b0001,//2 
              0b0000,//3
              0b0001,//4 
              0b0000,//5
              0b0001,//6 
              0b0000,//7
              0b0001,//8 
              0b0010,//9  phase
              0b0011,//10 phase
              0b0010,//11 phase
              0b0011,//12 phase
              0b0010,//13 phase
              0b0011,//14 phase
              0b0010,//15 phase
              0b0011,//16 phase
              0b0010,//17 phase
              0b0011,//18 phase
              0b0010,//19 phase
              0b0011,//20 phase
              0b0010,//21 phase
              0b0011,//22 phase
              0b0010,//23 phase
              0b0001,//24
              0b0000,//25
              0b0001,//26 
              0b0000,//27
              0b0001,//28
              0b0000,//29
              0b0001,//30
              0b0000,//31
              0b0001,//32
              0b0000,//33
              0b0001,//34 
              0b0000,//35
              0b0011,//36 phase
              0b0010,//37 phase
              0b0011,//38 phase
              0b0010,//39 phase
              0b0011,//40 phase
              0b0010,//41 phase
              0b0011,//42 phase
              0b0010,//43 phase
              0b0011,//44 phase
              0b0010,//45 phase
              0b0011,//46 phase
              0b0010,//47 phase
              0b0011,//48 phase
              0b0010,//49 phase
              0b0011,//50 phase
              0b0010,//51 phase
              0b0011,//52 phase
              0b0010,//53 phase
              0b0011,//54 phase
              0b0010,//55 phase
              0b0011,//56 phase
              0b0010,//57 phase
              0b0011,//58 phase
              0b0010,//59 phase
              0b0011,//60 phase
              0b0010,//61 phase
              0b0011,//62 phase
              0b0010,//63 phase
              0b0011,//64 phase
              0b0010,//65 phase
              0b0011,//66 phase
              0b0010,//67 phase
              0b0011,//68 phase
              0b0010,//69 phase
              0b0011,//70 phase
              0b0010,//71 phase
              0b0011,//72 phase
              0b0010,//73 phase
              0b0011,//74 phase
              0b0010,//75 phase
              0b0011,//76 phase
              0b0010,//77 phase
              0b0011,//78 phase
              0b0010,//79 phase
              0b0011,//80 phase
              0b0010,//81 phase
              0b0011,//82 phase
              0b0000,//83 phase
              0b0001,//84
              0b0000,//85
              0b0001,//86
              0b0000,//87
              0b0001,//88
              0b0000,//89
              0b0001,//90 
              0b0000,//91
              0b0001,//92
              0b0000,//93
              0b0001,//94
              0b0000,//95
              0b0011,//96 phase
              0b0010,//97 phase
              0b0011,//98 phase
              0b0010,//99 phase
              0b0011,//100 phase
              0b0010,//101 phase
              0b0011,//102 phase
              0b0010,//103 phase
              0b0011,//104 phase
              0b0010,//105 phase
              0b0011,//106 phase
              0b0010,//107 phase
              0b0011,//108 phase
              0b0010,//109 phase
              0b0011,//110 phase
              0b0010,//111 phase
              0b0011,//112 phase
              0b0010,//113 phase
              0b0011,//114 phase
              0b0010,//115 tooth phase
              0b0010,//116 tooth phase
              0b0010,//117 tooth phase
              0b0010,//118 tooth phase
              0b0010,//119 tooth phase
              0b0011,//120 phase
              0b0010,//121 phase
              0b0011,//122 phase
              0b0010,//123 phase
              0b0011,//124 phase
              0b0010,//125 phase
              0b0011,//126 phase
              0b0010,//127 phase
              0b0011,//128 phase
              0b0010,//129 phase
              0b0011,//130 phase
              0b0010,//131 phase
              0b0011,//132 phase
              0b0010,//133 phase
              0b0011,//134 phase
              0b0010,//135 phase
              0b0011,//136 phase
              0b0010,//137 phase
              0b0011,//138 phase
              0b0010,//139 phase
              0b0011,//140 phase
              0b0010,//141 phase
              0b0011,//142 phase
              0b0010,//143 phase
              0b0001,//144
              0b0000,//145
              0b0001,//146
              0b0000,//147
              0b0001,//148
              0b0000,//149
              0b0001,//150
              0b0000,//151
              0b0001,//152
              0b0000,//153
              0b0001,//154
              0b0000,//155
              0b0001,//156
              0b0000,//157
              0b0001,//158
              0b0000,//159
              0b0001,//160
              0b0000,//161
              0b0001,//162
              0b0000,//163
              0b0001,//164
              0b0000,//165
              0b0001,//166
              0b0000,//167
              0b0001,//168
              0b0000,//169
              0b0001,//170
              0b0000,//171
              0b0001,//172
              0b0000,//173
              0b0001,//174
              0b0000,//175
              0b0001,//176
              0b0000,//177
              0b0001,//178
              0b0000,//179
              0b0001,//180
              0b0000,//181
              0b0001,//182
              0b0000,//183
              0b0001,//184
              0b0000,//185
              0b0001,//186
              0b0000,//187
              0b0001,//188
              0b0010,//189 phase
              0b0011,//190 phase
              0b0010,//191 phase
              0b0011,//192 phase
              0b0010,//193 phase
              0b0011,//194 phase
              0b0010,//195 phase
              0b0011,//196 phase
              0b0010,//197 phase
              0b0011,//198 phase
              0b0010,//199 phase
              0b0011,//200 phase
              0b0010,//201 phase
              0b0011,//202 phase
              0b0010,//203 phase
              0b0001,//204
              0b0000,//205
              0b0001,//206
              0b0000,//207
              0b0001,//208
              0b0000,//209
              0b0001,//210
              0b0000,//211
              0b0001,//212
              0b0000,//213
              0b0001,//214
              0b0000,//215
              0b0001,//216
              0b0000,//217
              0b0001,//218
              0b0000,//219
              0b0001,//220
              0b0000,//221
              0b0001,//222
              0b0000,//223
              0b0001,//224
              0b0000,//225
              0b0001,//226 
              0b0000,//227
              0b0001,//228
              0b0000,//229
              0b0001,//230
              0b0000,//231
              0b0001,//232
              0b0000,//233
              0b0001,//234 
              0b0000,//235  tooth
              0b0000,//236  tooth
              0b0000,//237  tooth
              0b0000,//238  tooth
              0b0000};//239 tooth
                            
//-----------------------------------------------------------------------------------------------------------------------------------------------------------

void readbutton();
void PSA_ENGINE();
void PSA_0GRAD_ENGINE();
void PSA_50GRAD_ENGINE();

//PROGRAMA PRINCIPAL----------------------------------------------------------------------------------------------------------------------------------------

//INTERRUPTS

#int_timer2
void timer2_isr(void)
{    if(!input(start_rotation))
     {
      if(state_main == 1)
      {
      output_E (~(POSITIONS1[ counter++ ]));
      if (counter == 120) counter = 0;
      }
      if(state_main == 2)
      {
      output_E (~(POSITIONS2[ counter++ ]));
      if (counter == 240) counter = 0;
      }
      if(state_main == 3)
      {
      output_E (~(POSITIONS3[ counter++ ]));
      if (counter == 240) counter = 0;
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
//SETUPS-----------------------------------------------------------------------------------------------------------------------------------------------------
   
   output_E(0b0011);
   
   lcd_init();

   enable_interrupts(int_timer2);

   enable_interrupts(INT_EXT);                                                  //USO DA INTERRUPCAO PELO PUSHBUTTON

   ext_int_edge(0, H_TO_L);                                                     //INTERRUPCAO DO TIMER 0 PELO BOTAO NA BORDA DE DESCIDA
   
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
                case 1 : PSA_ENGINE();
                break;
                case 2 : PSA_0GRAD_ENGINE();
                break;
                case 3 : PSA_50GRAD_ENGINE();
                break;
                case 4 : state_main = 1;
                break;
               }   
     }   
}

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

void PSA_ENGINE()
{
    if (!(old_state_main == 1))
     {
      delay_us(50);
      lcd_putc("\f>  PSA ENGINE \n<<< ME7.4.9 >>>");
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

void PSA_0GRAD_ENGINE()
{
    if (!(old_state_main == 2))
     {
      delay_us(50);
      lcd_putc("\f> PSA_0ß_ENGINE \n<<< ME7.4.9 >>>");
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

//-----------------------------------------------------------------------------------------------------------------------------------------------------------

void PSA_50GRAD_ENGINE()
{
    if (!(old_state_main == 3))
     {
      delay_us(50);
      lcd_putc("\f>PSA_50ß_ENGINE \n<<< ME7.4.9 >>>");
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
      old_state_main = 3;
      return;
}

//-----------------------------------------------------------------------------------------------------------------------------------------------------------
