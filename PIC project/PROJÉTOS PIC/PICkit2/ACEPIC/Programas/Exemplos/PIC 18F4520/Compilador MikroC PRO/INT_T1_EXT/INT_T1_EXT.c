void interrupt()       //Função de tratamento da interrupção
{
if (PIR1.TMR1IF == 1)  /*Ocorrendo o estouro no registrador TMR1, portanto, se
                       ...o flag TMR1IF for para 1, executa o bloco abaixo */
  {
  PIR1.TMR1IF = 0;     //Limpa o flag de interrupção do Timer 1
  TMR1L = 0XFA;
  TMR1H = 0XFF;        //re-armazena os valores iniciais do Timer 1

  PORTD = ~PORTD;  //Inverte a posição da porta D
  }
}

void main()
{
TRISD = 0;               //Direciona toda a porta D como saída
PORTD = 0;               //Limpa a porta D apagando os LED's

T1CON = 0b00000111;      /*Configura o Registrador T1CON
                         RD16 = O -> Modo de escrita/leitura em 8 bits
                         T1RUN -> Bits de status
                         T1CKPS1 = 0 e T1CKPS0 = 0 ->  Prescaler 1:1
                         T1OSCEN = 0 -> Não utilizado cristal externo
                         /T1SYNC = 1 -> Sincronismo desabilitado
                         TMR1CS = 1 -> Incremento pelo clock externo
                                       ...pino RC0/T13CKI.
                         TMR1ON = 1 -> Habilita Timer 1 */


INTCON = 0b11000000;     /*Configura o registrador INTCON
                         GIE = 1 (bit7) -> Habilita a interrupção global
                         PEIE = 1 (bit 6) -> Habilita a interrupção de periféricos*/

PIE1.TMR1IE = 1;         //Habilita a interrupção do Timer 1


TMR1L = 0XFA;
TMR1H = 0XFF;            //Valor Inicial para o timer 0

while(1)
      {

      }
}