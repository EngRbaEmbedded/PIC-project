short conta = 0; 	 	//Variável de controle para a contagem

void interrupt()
{
if (PIR1.TMR2IF == 1) 		//Se ocorrer um overflow no timer 2
          {
          PIR1.TMR2IF = 0;  	//Limpa o Flag sinalizador de overflow
          TMR2 = 55;       		//Re-armazena os valores do registradores
          PR2 = 200;       		//...de contagem do Timer 2.
          if (conta >= 40)     	//Se variável conta >= 40-> (40x 25ms)
             {
             PORTD = ~PORTD;  	//Inverte os níveis lógicos da porta D
             conta = 0;       		//Zera a variável conta
             }
          conta++;            		//Incrementa a variável conta
         }
}

void main()
{
TRISD = 0;  			//Direciona toda a porta D como saída
PORTD = 0;   			//Limpa a porta D apagando os LED's

TMR2 = 55;   			//Valor inicial para o contador TMR2  = 55
PR2 = 200;  			//Valor inicial para o limite de contagem PR2 = 200

T2CON = 0b01111111;  	/*Neste regsitrador será feita a configuração do Timer 2
                      			TOUTPS3, TOUTPS2, TOUTPS1 e TOUTPS0 em nível lógico 1
                      			para ajustar o postcaler de 1:16;
                      			TMR2ON = 1 -> Inicia a contagem do Timer 2;
                     			 T2CKPS1 e T2CKPS0 em nível lógico 1 para ajuste do prestcaler */
INTCON = 0b11000000;	//Habilita a interrupção global e de periféricos (GIE e PEIE)
PIE1.TMR2IE = 1;		//Habilita a interrupção do Timer 2

while(1);

}

