sbit LCD_RS at RE0_bit;                 //Pino RS conectado ao pino 0 da porta E
sbit LCD_EN at RE1_bit;                 //Pino EN conectado ao pino 1 da porta E
sbit LCD_D7 at RD7_bit;                 //Pino de dado 7 conectado ao pino 7 da porta D
sbit LCD_D6 at RD6_bit;                 //Pino de dado 6 conectado ao pino 6 da porta D
sbit LCD_D5 at RD5_bit;                 //Pino de dado 5 conectado ao pino 5 da porta D
sbit LCD_D4 at RD4_bit;                 //Pino de dado 4 conectado ao pino 4 da porta D

// Direcionamento dos pinos
sbit LCD_RS_Direction at TRISE0_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D7_Direction at TRISD7_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D4_Direction at TRISD4_bit;

void main()
{
unsigned i;

ADCON1 = 0XFF;                                   //Desliga todos os conversores AD

Lcd_Init();          /* Inicializa e configura
                                                                                           os pinos de dados e controle
                                                                                           do microcontrolador para o LCD */
Lcd_Cmd(_LCD_CURSOR_OFF);                  //Desliga o cursor do LCD

Lcd_Out(1, 1, "LCD Display Text");                 //Escreve a mensagem no LCD

while(1) {                                         //Inicia while

          Lcd_Cmd(_LCD_RETURN_HOME);          //Coloca o cursor na linha 1 conluna 1
          Lcd_Cmd(_LCD_UNDERLINE_ON);         //Liga o "underline" do cursor

          for(i=0;i<=15;i++)                                  //Inicia loop de 16 posições
             {
             Lcd_Cmd(_LCD_MOVE_CURSOR_RIGHT);         //Move o cursor 1 posição para direita
             Delay_ms(100);                                           //Atraso de 100 ms
             }
          for(i=0;i<=15;i++)                                 //Inicia novo loop de 16 posições
             {
             Lcd_Cmd(_LCD_MOVE_CURSOR_LEFT);         //Move o cursor 1 posição para esquerda
             Delay_ms(100);                                          //Atraso de 100ms
             }

          Lcd_Cmd(_LCD_TURN_OFF);                          //Desliga o LCD
          Delay_ms(500);                                           //Atraso de 500 ms
          Lcd_Cmd(_LCD_TURN_ON);                           //Liga novamente o LCD

          }                                                         //Finaliza while

}