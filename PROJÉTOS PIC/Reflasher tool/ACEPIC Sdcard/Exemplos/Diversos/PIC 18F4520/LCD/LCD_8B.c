void main()
{
unsigned i;
  
ADCON1 = 0X0F;   //Desliga todos os conversores AD


Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);  /* Initializa e configura
                                                   os pinos de dados e controle
                                                   do microcontrolador para o LCD */
Lcd8_Cmd(Lcd_Clear);
Lcd8_Cmd(Lcd_CURSOR_OFF);  //Desliga o cursor do LCD

Lcd8_Out(1, 1, "LCD Display Text"); //Escreve a mensagem no LCD

while(1) { //Inicia while

          Lcd8_Cmd(LCD_RETURN_HOME);  //Coloca o cursor na linha 1 conluna 1
          Lcd8_Cmd(LCD_UNDERLINE_ON); //Liga o "underline" do cursor

          for(i=0;i<=15;i++)  //Inicia loop de 16 posições
             {
             Lcd8_Cmd(LCD_MOVE_CURSOR_RIGHT); //Move o cursor 1 posição para direita
             Delay_ms(100);                   //Atraso de 100 ms
             }
          for(i=0;i<=15;i++) //Inicia novo loop de 16 posições
             {
             Lcd8_Cmd(LCD_MOVE_CURSOR_LEFT); //Move o cursor 1 posição para esquerda
             Delay_ms(100);                  //Atraso de 100ms
             }

          Lcd8_Cmd(LCD_TURN_OFF);  //Desliga o LCD
          Delay_ms(500);           //Atraso de 500 ms
          Lcd8_Cmd(LCD_TURN_ON);   //Liga novamente o LCD

          } //Finaliza while

} //Finaliza main