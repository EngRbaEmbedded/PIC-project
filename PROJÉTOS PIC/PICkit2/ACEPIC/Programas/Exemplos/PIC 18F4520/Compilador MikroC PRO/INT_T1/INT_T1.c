short conta = 0; //Variável de controle para contagem com o Timer 1


void interrupt()       //Função de tratamento da interrupção
{
if (PIR1.TMR1IF == 1)  /*Ocorrendo o estouro no registrador TMR1, portanto, se
                       ...o flag TMR1IF for para 1, executa o bloco abaixo */
  {
  PIR1.TMR1IF = 0;     //Limpa o flag de interrupção do Timer 1
  TMR1L = 0XDC;  
  TMR1H = 0X0B;        //re-armazena os valores iniciais do Timer 1
  conta++;
  if (conta >= 4)      //Se ocorreu a interrupção por 4 vezes
     {
      PORTD = ~PORTD;  //Inverte a posição da porta D
      conta = 0;       //Zera a variável de controle
     }
  }
}

void main()
{
TRISD = 0;               //Direciona toda a porta D como saída
PORTD = 0;               //Limpa a porta D apagando os LED's

T1CON = 0b00110101;      /*Configura o Registrador T1CON
                         RD16 = O -> Modo de escrita/leitura em 8 bits
                         T1RUN -> Bits de status
                         T1CKPS1 = 1 e T1CKPS0 = 1 ->  Prescaler 1:8
                         T1OSCEN = 0 -> Não utilizado cristal externo
                         /T1SYNC = 1 -> Sincronismo desabilitado
                         TMR1CS = 0 -> Incremento pelo ciclo de máquina
                                       ...0,5us para o cristal de 8MHz.
                         TMR1ON = 1 -> Habilita Timer 1 */

INTCON = 0b11000000;     /*Configura o registrador INTCON
                         GIE = 1 (bit7) -> Habilita a interrupção global
                         PEIE = 1 (bit 6) -> Habilita a interrupção de periféricos*/

PIE1.TMR1IE = 1;         //Habilita a interrupção do Timer 1

TMR1L = 0XDC;
TMR1H = 0X0B;            //Valor Inicial para o timer 0

while(1);
}