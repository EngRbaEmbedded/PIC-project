#include "16keys.c"            //Inclui o arquivo 16keys.c ao projeto

sbit LCD_RS at RE0_bit;        //Pino RS conectado ao pino 0 da porta E
sbit LCD_EN at RE1_bit;        //Pino EN conectado ao pino 1 da porta E
sbit LCD_D7 at RD7_bit;        //Pino de dado 7 conectado ao pino 7 da porta D
sbit LCD_D6 at RD6_bit;        //Pino de dado 6 conectado ao pino 6 da porta D
sbit LCD_D5 at RD5_bit;        //Pino de dado 5 conectado ao pino 5 da porta D
sbit LCD_D4 at RD4_bit;        //Pino de dado 4 conectado ao pino 4 da porta D

// Direcionamento dos pinos
sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D7_Direction at TRISD7_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D4_Direction at TRISD4_bit;


void main()
{
TRISB = 0x0F;        /*Direciona Bits menos significativos da porta B
                     ...como entrada e os mais significativos como saída*/
PORTB = 0x00;        //Limpa a porta B
INTCON2.RBPU = 0;
ADCON1 = 0XFF;       //Desliga todos os conversores AD

Lcd_Init();          /* Inicializa e configura os pinos de dados e controle
                     do microcontrolador para o LCD */
Lcd_Cmd(_LCD_CURSOR_OFF); //Desliga o cursor do LCD
Lcd_Out(1, 1, " TECLADO ACEPIC ");        //Escreve texto no LCD
Lcd_Cmd(_LCD_SECOND_ROW);                 //Envia cursor para linha 2 do LCD

tecla_pres = 0;                           //Limpa a variável tecla_pres
conta = 0;                                //Limpa a variável conta


while(1) {
         tecla = trata_teclas();     /*Chama função trata_teclas() e esta retorna
                                     ...um valor armazenando em tecla*/
         if (tecla_pres==1)          //Se alguma tecla for pressionada
            {
            if (conta>=16)           //Se variável conta >= 16
               {
               conta = 0;            //Zera variável conta
               Lcd_Out(2,1,"                ");    //Limpa linha 2 do LCD
               Lcd_Cmd(_LCD_SECOND_ROW);           //Envia cursor para linha 2
               }
               conta++;              //Se variável conta < 16, incrementa conta
               Lcd_Chr_Cp(tecla);    //...e mostra valor da tecla pressionada
            }
         tecla_pres = 0;             //zera variável tecla_pres
         }
}