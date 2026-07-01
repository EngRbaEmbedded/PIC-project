short conta = 0;      //Variável de controle para contagem com o Timer 0
short conta1 = 0;     //Variável de controle para contagem com o Timer 1

void interrupt()        //Função de tratamento da interrupção
{
if (INTCON.T0IF == 1)   /*Se ocorrer a interrupção do Timer 1, portanto, se
                        o flag T0IF for para 1, esxecuta o bloco abaixo */
   {
   INTCON.T0IF = 0;      //Limpa o flag de interrupção do Timer 0
   TMR0 = 61;            //re-armazena o valor inicial do Timer 0
   if (conta >= 20)      //Se ocorreu a interrupção por 20 vezes
      {
      PORTD.F0 = ~PORTD.F0;  /*Inverte a posição somente do pino 1 da porta D
                             onde se encontra conectado o LED2*/
      conta = 0;             //Zera a variável de controle
      }
   conta++;                  /*Incrementa a variável de controle, caso não tenha
                             ocorrido a interrupção por 20 vezes*/
   }
   
if (PIR1.TMR1IE == 1) /*Se ocorrer a interrupção do Timer 1, portanto, se
                      o flag T0IF for para 1, esxecuta o bloco abaixo */
   {
   PIR1.TMR1IE = 0;  //Limpa o flag de interrupção do Timer 1
   TMR1L = 0xDC;  	 //Parte menos significativa do valor 0X0BDC
   TMR1H = 0x0B;  	 //Parte mais significativa do valor 0X0BDC
   if (conta1 >= 4)  //Se ocorreu a interrupção por 4 vezes
      {
      PORTD.F6 = ~PORTD.F6;
      PORTD.F7 = ~PORTD.F7; /*Inverte a posição somente dos pinos 6 e 7 da porta D
                             onde se encontram conectados os LED's 7 e 8*/
      conta1 = 0;    //Zera a variável de controle
      }
   conta1++;         /*Incrementa a variável de controle, caso não tenha
                     ocorrido a interrupção por 4 vezes*/
   }
}


void main()
{
TRISD = 0;           //Direciona toda a porta D como saída
PORTD = 0;           //Limpa a porta D apagando os LED's

OPTION_REG = 0X87;   /*Configura o Registrador OPTION_REG
                     RBPU = 1 -> PULL UP's porta B desligados
                     INTEDG = 0 Interrupção na borda de descida do sinal
                     ...no pino RB0 (não utilizado neste exemplo).
                     T0CS = 0 -> Incremento pelo ciclo de máquina
                     ...0,5us para o cristal de 8MHz.
                     T0SE = 0 -> Incremento na borda de subida.
                     PSA = 0 -> Prescale aplicado ao Timer 0
                     PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/

TMR0 = 61;           //Valor Inicial para o timer 0

TMR1L = 0xDC;  		//Parte menos significativa do valor 0X0BDC
TMR1H = 0x0B;  		//Parte mais significativa do valor 0X0BDC

T1CON = 0b00110001;  	/*Neste regsitrador será feita a configuração do Timer 1
                      T1CKPS1 e T1CKPS2 em nível lógico 1 para ajustar o pres-
                      ...caler de 1:8;
                      T1OSCEN = 0 -> Desabilitado o oscilador externo;
                      /T1SYNC = 0 -> Sincronismo desligado;
                      TMR1CS = 0 -> Clock interno pelo ciclo de máquina;
                      TMR1ON = 1 -> Inicia o contador Timer 1 */
                      
INTCON = 0b11100000;  /*Configura o registrador INTCON
                      GIE = 1 (bit7) -> Habilita a interrupção global
                      PEIE = 1 (bit 6)-> Habilita a interrupção dos periféricos
                      T0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0*/
                      
PIE1.TMR1IF = 1;


while(1)
      {
      //PORTD = ~PORTD;
      //PORTD.F0 = ~PORTD.F0;
      /*PORTD.F1 = ~PORTD.F1;  Inverte a posição somente dos pinos 0  e 1 da porta D
                             onde estão conectados os LED's 1 e 2 */
      //delay_ms(300);        //Atraso (delay) de 300ms
      }

}