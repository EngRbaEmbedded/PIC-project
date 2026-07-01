#include "ds1307.c"

sbit LCD_RS at RE0_bit;         //Pino RS conectado ao pino 0 da porta E
sbit LCD_EN at RE1_bit;         //Pino EN conectado ao pino 1 da porta E
sbit LCD_D7 at RD7_bit;         //Pino de dado 7 conectado ao pino 7 da porta D
sbit LCD_D6 at RD6_bit;         //Pino de dado 6 conectado ao pino 6 da porta D
sbit LCD_D5 at RD5_bit;         //Pino de dado 5 conectado ao pino 5 da porta D
sbit LCD_D4 at RD4_bit;         //Pino de dado 4 conectado ao pino 4 da porta D

// Direcionamento dos pinos
sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D7_Direction at TRISD7_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D4_Direction at TRISD4_bit;

/******************** Escreve a Hora e a Data no Display **********************/
void esc_LCD(unsigned short linha,unsigned short coluna )
{
unsigned short col;

col = coluna;
/*Quando lido do DS 1307 um valor, por exemplo 10 horas, esta variável conterá
a hora da seguinte maneira: 0x10. Sendo assim para mostrarmos no LCD, precisamos
'montar' esta variável para correta exibição no LCD, então para escrevermos a
hora 10, precisamos primeiramente enviar o casractere 0x31 e depois o caractere
0x30.
Sendo assim, o cálculo ((hora & 0xF0) >> 4) + 0x30) será o responsável por enviar
o caracter 0x30, ou seja, 
hora = 0b00010000 & 0b11110000 = 0b00010000 + 0b00110000
= 0b00010000 >> 4 = 0b00000001 + 0b00110000 = 0b00110001 = 0x31
O cálculo (hora & 0x0F) + 0x30) enviará o caractere 0x31, ou seja,
hora = 0b00010000 & 0b00001111 = 0b00000000 + 0b00110000 = 0b00110000 = 0x30.
Os outros cálculos seguem o mesmo padrão... É interessante verificar o datasheet
do DS1307 para maiores informações...
*/
Lcd_Chr(linha,coluna,((hora & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha,coluna+1,(hora & 0x0F) + 0x30);
Lcd_Chr(linha,coluna+2,':');
Lcd_Chr(linha,coluna+3,((minuto & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha,coluna+4,(minuto & 0x0F) + 0x30);
Lcd_Chr(linha,coluna+5,':');
Lcd_Chr(linha,coluna+6,((segundo & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha,coluna+7,(segundo & 0x0F) + 0x30);

coluna = col;

Lcd_Chr(linha+1,coluna,((dia & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha+1,coluna+1,(dia & 0x0F) + 0x30);
Lcd_Chr(linha+1,coluna+2,'/');
Lcd_Chr(linha+1,coluna+3,((mes & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha+1,coluna+4,(mes & 0x0F) + 0x30);
Lcd_Chr(linha+1,coluna+5,'/');
Lcd_Chr(linha+1,coluna+6,((ano & 0xF0) >> 4) + 0x30);
Lcd_Chr(linha+1,coluna+7,(ano & 0x0F) + 0x30);
}

void main() {
TRISB = 0b00001111;   /*Faz bits mais significativos da porta b como saída e
                      ...os menos significativos como entrada */
PORTB = 0b00000000;   //Limpa a porta B
INTCON2.RBPU = 0;      //Habilita resistores de Pull up

ADCON1 = 0XFF;        //Desliga todos os conversores AD

Lcd_Init();           /*Inicializa e configura
                      os pinos de dados e controle
                      do microcontrolador para o LCD */
Lcd_Cmd(_LCD_CURSOR_OFF);                  //Desliga o cursor do LCD
Lcd_Out(1, 1, " RTC UTILIZANDO ");   //Escreve texto na linha 1 do LCD
Lcd_Out(2, 1, "   I2C-DS1307   ");   //Escreve texto na linha 2 do LCD

ds1307_init();  //Chama função para a inicialização do RTC

delay_ms(2000);          //Atraso de 2000ms (2 segundos)

Lcd_Cmd(_LCD_CLEAR);     //Limpa o LCD
Lcd_Out(1,1,"Hora: ");  //Escreve o texto na linha 1
Lcd_Out(2,1,"Data: ");  //Escreve o texto na linha 2

while(1) {
          ds1307_leitura();  //Chama a função para leitura do DS1307
          esc_LCD(1,7);      /*chama a função para escrever as horas e o
                             ...calendário no LCD*/

          if (!PORTB.RB0)            //Se pressionada a tecla 'A'
             {
             hora++;                //Incrementa hora
              /**** Ajuste para mostrar horas num intervalo de 0 à 23 horas ***/
             if (hora == 0x0A) hora = 0x10;
             if (hora == 0x1A) hora = 0x20;
             if (hora >= 0x24) hora = 0x00;

             ds1307_escreve();      //Escreve a hora ajustada no DS1307
             delay_ms(300);         //Delay de 300ms
             }
          if (!PORTB.RB1)            //Se a tecla 'B' for pressionada
             {
             minuto++;              //Incrementa minuto
             /**** Ajuste p/ mostrar minutos num intervalo de 0 à 59 minutos ***/
             if (minuto == 0x0A) minuto = 0x10;
             if (minuto == 0x1A) minuto = 0x20;
             if (minuto == 0x2A) minuto = 0x30;
             if (minuto == 0x3A) minuto = 0x40;
             if (minuto == 0x4A) minuto = 0x50;
             if (minuto >= 0x60) minuto = 0x00;

             ds1307_escreve();      //Escreve os minutos ajustados no DS1307
             delay_ms(300);         //Delay de 300ms
             }
          if (!PORTB.RB2)            //Se a tecla 'C' for pressionada
             {
             dia++;                 //Incrementa dia
             /**** Ajuste p/ mostrar dias num intervalo de 1 à 31 dias ***/
             if (dia == 0x0A) dia = 0x10;
             if (dia == 0x1A) dia = 0x20;
             if (dia == 0x2A) dia = 0x30;
             if (dia >= 0x32) dia = 0x01;
             ds1307_escreve();      //Escreve os dias ajustados no DS1307
             delay_ms(300);         //Delay de 300ms
             }
          if (!PORTB.RB3)            //Se a tecla 'D' for pressionada
             {
             mes++;                 //Incrementa mes
             /**** Ajuste p/ mostrar mes num intervalo de 1 à 12 meses ***/
             if (mes == 0x0A) mes = 0x10;
             if (mes >= 0x13) mes = 0x01;
             ds1307_escreve();      //Escreve o mes ajustado no DS1307
             delay_ms(300);         //Atraso de 300ms
             }
          delay_ms(50);             //Atraso de 50ms
          }
}