#include <p18F4520.h>
#include <delays.h>			//Inclui a biblioteca de funções para os delays
#include <stdio.h>			//Inclui a biblioteca de funções ‘standard’ 

#include "lcd_4b.h"			//Inclui a biblioteca lcd_4b.h
 
 // Frequencia do oscilador = 8MHz
 // Ciclo de máquina  = 1/(Fosc/4) = 0,5us
 #pragma config OSC = HS                //Configura o oscilador a cristal 
 #pragma config WDT = OFF            //Desabilita o Watchdog Timer (WDT).
 #pragma config PWRT = ON           //Habilita o Power-up Timer (PWRT).
 #pragma config BOREN = ON         //Habilita Brown-out reset 
 #pragma config BORV = 1              //Tensão do BOR é 4,33V.
 #pragma config PBADEN = OFF     //RB0,1,2,3 e 4 configurado como I/O digital.
 #pragma config LVP = OFF             //Desabilita o Low Voltage Program.
 
unsigned long res_ad;	//variável de armazenamento da conversão AD
unsigned long res_temp;	//variável de armazenamento da conversão AD
unsigned long tensao;	//variavel de resultado em tensão
char buf_lcd[16];		//matriz de armazenamento da mensagem para o LCD  
 
 void main()
 {
 TRISAbits.TRISA0 = 1;        //Direciona o pino 0 da porta A como entrada
 TRISAbits.TRISA1 = 1;        //Direciona o pino 1 da porta A como entrada
                   
 ADCON2 = 0b10100001;     /*ADFM1 = 1 -> Resultado da conversão AD
                                    ... justificado à direita
                                                 -
                                                 ****Velocidade de aquisição em 8TAD
                                                 ACQT2 = 1
                                                 ACQT1 = 0
                                                 ACQT0 = 0
                                                 ****Fonte de clock em Fosc/8
                                                 ADCS2 = 0
                                                 ADCS1 = 0
                                                 ADCS0 = 1*/        
 
   ADCON1 = 0b00001101;      /* -
                                                 	-
                                                 	VCFG1 = 0 -> Vref- = terra
                                                 	VCFG0 = 1 -> Vref+ = VDD
                                                 	*****Seleciona os canais AN0 e AN1 como analógicos
                                                 	PCFG3 = 1
                                                 	PCFG2 = 1
                                                 	PCFG1 = 0
                                                 	PCFG0 = 1*/
 lcd_inicio();                            	//Inicializa o LCD

while(1)
     {
     ADCON0 = 0b00000001;  		/*Seleciona Canal 0 para conversão
                                                                  ...e habilita o conversor AD*/
     ADCON0bits.GO = 1;                        //Inicializa a conversão
     while(ADCON0bits.GO);                  //Aguarda o término da conversão
 
     res_ad = ADRES;                              //atribui o valor convertido à variável res_ad0
 
     tensao = (res_ad*5000) / 1023;    //Calcula o valor em mV para o resultado obtido
 
     sprintf(buf_lcd,"AN0 = %04lu mV   ",tensao);     /*Armazena na variável buf_lcd a  
                                                                            ...string formatada com valor da
                                                                            ... tensão. Ex: AN0 = 0568mV*/
     lcd_posicao(1,1);                               //Posiciona o cursor do LCD na coluna 1 da linha 1
     lcd_escreve_bf(buf_lcd);                  //Envia a variável buf_lcd para o LCD 
 
     ADCON0 = 0b00000101;                   /*Seleciona Canal 1 para conversão        
                                                                   ...e habilita o conversor AD*/
 
     ADCON0bits.GO = 1;                         //Inicializa a conversão
     while(ADCON0bits.GO);                   //Agurarda o término da conversão
 
     res_temp = ADRES;                               //atribui o valor convertido à variável res_temp
 
     tensao = (res_temp*5000) / 1023;    //Calcula o valor em mV para o resultado obtido
 
     sprintf(buf_lcd,"AN1 = %04lu mV   ",tensao);        /*Armazena na variável buf_lcd a  
                                                                            ...string formatada com valor da
                                                                            ... tensão. Ex: AN0 = 0568mV*/ 
     lcd_posicao(2,1);                               //Posiciona o cursor do LCD na coluna 1 da linha 2
     lcd_escreve_bf(buf_lcd);                  //Envia a variável buf_lcd para o LCD 
 
     Delay10KTCYx(40);                             //Atraso de 200ms
     }   
 }
