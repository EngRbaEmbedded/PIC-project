void main()
{
short conta = 0;           //Variável de controle para a contagem

TRISD = 0;                 //Direciona toda a porta D como saída
PORTD = 0;                 //Limpa a porta D apagando os LED's

OPTION_REG = 0X87;         /*Configura o Registrador OPTION_REG
                           RBPU = 1 -> PULL UP's porta B desligados
                           INTEDG = 0 Interrupção na borda de descida do sinal
                           ...no pino RB0 (não utilizado neste exemplo).
                           T0CS = 0 -> Incremento pelo ciclo de máquina
                           ...0,5us para o cristal de 8MHz.
                           T0SE = 0 -> Incremento na orda de subida.
                           PSA = 0 -> Prescale aplicado ao Timer 0
                           PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/
TMR0 = 61;                //Valor Inicial para o timer 0

while(1)
      {
      if (INTCON.T0IF == 1) //Se ocorrer um overflow no timer 0
          {
          INTCON.T0IF = 0;  //Limpa o Flag sinalizador de overflow
          TMR0 = 61;        //Retoma o valor inicial para o Timer 0
          if (conta >= 40)  //Se a variável conta for maior ou igual a 40
             {
             PORTD = ~PORTD; //Inverte os Bits da porta D, acendendo ou apagando
                             //...os LED's
             conta = 0;      //...e zera novamente a variável para a próxima
                             //...contagem
             }
          conta++;           //incrementa a variável conta++

          }
      }

}