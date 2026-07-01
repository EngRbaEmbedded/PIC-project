short conta = 0; 	//Variável de controle para contagem com o Timer 1

 void interrupt()       	//Função de tratamento da interrupção
 {
 if (PIR2.TMR3IF == 1)  	/*Ocorrendo o estouro no registrador TMR3, portanto, se
                       		 ...o flag TMR3IF for para 3, executa o bloco abaixo */
   {
   PIR2.TMR3IF = 0;     	//Limpa o flag de interrupção do Timer 3
   TMR3L = 0XDC;
   TMR3H = 0X0B;        	//re-armazena os valores iniciais do Timer 3
   conta++;
   if (conta >= 4)      	//Se ocorreu a interrupção por 4 vezes
      {
       PORTD = ~PORTD;  	//Inverte a posição da porta D
       conta = 0;       	//Zera a variável de controle
      }
   }
 }

 void main()
 {
 TRISD = 0;               	//Direciona toda a porta D como saída
 PORTD = 0;              	//Limpa a porta D apagando os LED's

 T3CON = 0b00110101;      	/*Configura o Registrador T3CON
                          	RD16 = O -> Modo de escrita/leitura em 8 bits

                          	T3CKPS1 = 1 e T3CKPS0 = 1 ->  Prescaler 1:8

                          	/T3SYNC = 3 -> Sincronismo desabilitado
                          	TMR3CS = 0 -> Incremento pelo ciclo de máquina
                                	...0,5us para o cristal de 8MHz.
                         	TMR3ON = 1 -> Habilita Timer 1 */


 INTCON = 0b11000000;     	/*Configura o registrador INTCON
                          	GIE = 1 (bit7) -> Habilita a interrupção global
                          	PEIE = 1 (bit 6) -> Habilita a interrupção de periféricos*/

 PIE2.TMR3IE = 1;         	//Habilita a interrupção do Timer 1


 TMR3L = 0XDC;
 TMR3H = 0X0B;            	//Valores Iniciais para o timer 1

 while(1)
       {
       }
 }
