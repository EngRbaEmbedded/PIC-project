void main()
{
short conta = 0; 	 	//Variável de controle para a contagem

TRISD = 0;  			//Direciona toda a porta D como saída
PORTD = 0;   			//Limpa a porta D apagando os LED's

TMR2 = 0;   //Valor inicial para o contador TMR2
PR2 = 195;  //Valor inicial para o limite de contagem PR2

T2CON = 0b01111111;  /*Neste regsitrador será feita a configuração do Timer 2
                       TOUTPS3, TOUTPS2, TOUTPS1 e TOUTPS0 em nível lógico 1
                       para ajustar o prescaler de 1:16;
                       TMR2ON = 1 -> Inicia a contagem do Timer 2;
                       T2CKPS1 e T2CKPS0 em nível lógico 1 para ajuste do
                       postcaler */

while(1)
      {
      if (PIR1.TMR2IF == 1) 	//Se ocorrer um overflow no timer 2
          {
          PIR1.TMR2IF = 0;  	//Limpa o Flag sinalizador de overflow
          TMR2 = 0;       //Re-armazena os valores do registradores
          PR2 = 195;       //de contagem do Timer 2.
          if (conta >= 40)     //Se variável conta >= 40-> (40x 25ms)
             {
             PORTD = ~PORTD;  //Inverte os níveis lógicos da porta D
             conta = 0;       //Zera a variável conta
             }
          conta++;            //Incrementa a variável conta
         }
     }
}
