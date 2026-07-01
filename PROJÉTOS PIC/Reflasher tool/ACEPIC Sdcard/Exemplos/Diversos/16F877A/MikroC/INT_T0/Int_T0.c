short conta = 0;          //Variável de controle para contagem com o Timer 0

void interrupt()          //Função de tratamento da interrupção
{
if (INTCON.T0IF == 1)     /*Se ocorrer a interrupção do Timer 1, portanto, se
                          o flag T0IF for para 1, esxecuta o bloco abaixo */
   {
   INTCON.T0IF = 0;       //Limpa o flag de interrupção do Timer 0
   TMR0 = 61;             //re-armazena o valor inicial do Timer 0
   if (conta >= 20)          //Se ocorreu a interrupção por 20 vezes
      {
      PORTD.F1 = ~PORTD.F1;  /*Inverte a posição somente do pino 1 da porta D
                             onde se encontra conectado o LED2*/
      conta = 0;             //Zera a variável de controle
      }
   conta++;                  /*Incrementa a variável de controle, caso não tenha
                             ocorrido a interrupção por 20 vezes*/
   }
}


void main()
{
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
INTCON = 0b10100000;      /*Configura o registrador INTCON
                          GIE = 1 (bit7) -> Habilita a interrupção global
                          T0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                          T0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */
TMR0 = 61;                //Valor Inicial para o timer 0

while(1)
      {
      PORTD.F0 = ~PORTD.F0;  /*Inverte a posição somente do pino 0 da porta D
                             onde está conectado o LED 1 */
      delay_ms(1000);        //Atraso (delay) de 1000ms (1 segundo)
      }

}