void main()
{
short conta = 0;     //Variável de controle para a contagem

TRISD = 0b00000000; //Direciona toda a porta D como saída
PORTD = 0b00000000; //Limpa a porta D apagando os LED's

/*Nestes registradores serão armazenados o valor 3036 (0X0BDC) conforme nosso
cálculo, sendo que o valor será separado em 2 partes de 8 bits, onde a parte
menos significativa (0XDC) ficará armazenada no registrador TMR1L e a parte mais
significativa (0X0B) ficará armazenada no registrador TMR1H.*/

TMR1L = 0xDC;  	    //Parte menos significativa do valor 0X0BDC
TMR1H = 0x0B;  	    //Parte mais significativa do valor 0X0BDC

T1CON = 0b00110001; /*Neste regsitrador será feita a configuração do Timer 1
                    T1CKPS1 e T1CKPS2 em nível lógico 1 para ajustar o pres-
                    caler de 1:8;
                    T1OSCEN = 0 -> Desabilitado o oscilador externo;
                    /T1SYNC = 0 -> Sincronismo desligado;
                    TMR1CS = 0 -> Clock interno pelo ciclo de máquina;
                    TMR1ON = 1 -> Inicia o contador Timer 1 */

while(1)
      {
      if (PIR1.TMR1IF == 1) 	//Se ocorrer um overflow no timer 1
          {
          PIR1.TMR1IF = 0;  	//Limpa o Flag sinalizador de overflow
          TMR1L = 0xDC;       	//Re-armazena os valores do registradores
          TMR1H = 0x0B;       	//...de contagem do Timer 1.
          if (conta >= 4)     	//Se variável conta >= 4 -> (4 x 250ms)
             {
             PORTD = ~PORTD;  	//Inverte os níveis lógicos da porta D
             conta = 0;       	//Zera a variável conta
             }
          conta++;            	//Incrementa a variável conta
         }
     }
}

