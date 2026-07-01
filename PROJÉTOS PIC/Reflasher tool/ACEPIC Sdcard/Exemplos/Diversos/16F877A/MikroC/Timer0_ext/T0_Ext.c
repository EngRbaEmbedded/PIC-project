void main()
{
TRISD = 0;			//Direciona toda a porta D como saída
PORTD = 0;			//Limpa a porta D apagando os LED's

OPTION_REG = 0b10110000;    /*Configura o Registrador OPTION_REG
                           	RBPU = 1 -> PULL UP's porta B desligados
                           	INTEDG = 0 Interrupção na borda de descida do sinal
                           	...no pino RB0 (não utilizado neste exemplo).
                           	T0CS = 1 -> Incremento na transição do pino RA4/T0CKI
                           	T0SE = 1 -> Incremento na borda de subida.
                           	PSA = 0 -> Prescale aplicado ao Timer 0
                          	PS2, PS1 e PS0 = 0 -> Prescale = 1:2*/
TMR0 = 250;                	//Valor Inicial para o timer 0

while(1)
      {
      if (INTCON.T0IF == 1) 	//Se ocorrer um overflow no timer 0
          {
          INTCON.T0IF = 0;  	//Limpa o Flag sinalizador de overflow
          TMR0 = 250;       	//Retoma o valor inicial para o Timer 0
          PORTD = ~PORTD;   	//Inverte os Bits da porta D, acendendo ou apagando
                            		//...os LED's

          }
      }
}
