void main()
{
TRISD = 0b00000000;  			//Direciona toda a porta D como saída
PORTD = 0b00000000;   			//Limpa a porta D apagando os LED's

/*Nestes registradores serão armazenados o valor 65530 (0XFFFA) conforme
nosso cálculo, sendo que o valor será separado em 2 partes de 8 bits,
onde a parte menos significativa (0XFA) ficará armazenada no registrador
TMR1L e a parte mais significativa (0XFF) ficará armazenada no registrador TMR1H.*/

TMR1L = 0xFA;  		//Parte menos significativa do valor 0XFFFA
TMR1H = 0xFF;  		//Parte mais significativa do valor 0XFFFA

T1CON = 0b00000011;  	/*Neste regsitrador será feita a configuração do Timer 1
                      	T1CKPS1 e T1CKPS2 em nível lógico 0 para ajustar o pres-
                      	caler de 1:1;
                      	T1OSCEN = 0 -> Desabilitado o oscilador externo;
                      	/T1SYNC = 0 -> Sincronismo desligado;
                     	TMR1CS = 1 -> Clock interno pelo ciclo de máquina;
                      	TMR1ON = 1 -> Inicia o contador Timer 1 */

while(1)
      {
      if (PIR1.TMR1IF == 1) 	//Se ocorrer um overflow no timer 1
          {
          PIR1.TMR1IF = 0;  	//Limpa o Flag sinalizador de overflow
          TMR1L = 0xFA;      	//Re-armazena os valores do registradores
          TMR1H = 0xFF;       	//...de contagem do Timer 1.
          PORTD = ~PORTD;	//Inverte a posição dos pinos da porta D
          }
     }
}

