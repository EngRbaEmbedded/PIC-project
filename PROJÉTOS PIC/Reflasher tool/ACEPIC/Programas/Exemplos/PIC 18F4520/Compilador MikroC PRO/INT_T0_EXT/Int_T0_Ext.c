void interrupt()         //Função de tratamento da interrupção
{
if (INTCON.TMR0IF == 1)  /*Ocorrendo o estouro no registrador TMR0, portanto, se
                         o flag TMR0IF for para 1, executa o bloco abaixo */
  {
  INTCON.TMR0IF = 0;      //Limpa o flag de interrupção do Timer 0
  TMR0L = 250;            //Valor Inicial para a parte baixa
  PORTD = ~PORTD;         //Inverte a situação dos Led's da Porta D
  }
}

void main()
{
TRISD = 0;               //Direciona toda a porta D como saída
PORTD = 0;               //Limpa a porta D apagando os LED's

T0CON = 0b11110000;      /*Configura o Registrador T0CON
                         TMR0ON = 1 -> Habilita o TIMER 0
                         T08BIT = 1 -> TIMER 0 no modo 8 bits
                         T0CS = 1 -> Incremento pelo clock externo
                                     ...aplicado ao pino T0CKI.
                         T0SE = 1 -> Incremento na borda de subida.
                         PSA = 0 -> Prescaler aplicado ao Timer 0
                         PS2, PS1 e PS0 = 0 -> Prescale = 1:2*/

INTCON = 0b10100000;     /*Configura o registrador INTCON
                         GIE = 1 (bit7) -> Habilita a interrupção global
                         TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                         TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */

TMR0L = 250;            //Valor Inicial para a parte baixa

while(1)                 //Loop principal
      {

      }
}