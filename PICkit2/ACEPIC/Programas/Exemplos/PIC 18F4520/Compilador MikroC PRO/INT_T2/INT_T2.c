short conta = 0;

void interrupt()       //Função de tratamento da interrupção
{
if (PIR1.TMR2IF == 1)  /*Ocorrendo o estouro no registrador TMR2, portanto, se
                       ...o flag TMR2IF for para 1, executa o bloco abaixo */
  {
  PIR1.TMR2IF = 0;     //Limpa o flag de interrupção do Timer 2
  TMR2 = 0;            //Valor inicial do Timer 2
  conta++;             //Incrementa a variável conta
  if (conta>=40)       //Sendo conta = 40 -> 25ms
     {
     PORTD = ~PORTD;  //Inverte a posição da porta D
     conta = 0;       //Zera a variável conta
     }
  }
}

void main()
{
TRISD = 0;               //Direciona toda a porta D como saída
PORTD = 0;               //Limpa a porta D apagando os LED's

T2CON = 0b01100111;      /*Configura o Registrador T2CON
                         ******* POSTCALER 1:13 *********
                         TOUTPS3 = 1
                         TOUTPS2 = 1
                         TOUTPS1 = 0
                         TOUTPS0 = 0 
                         *******************************
                         TMR2ON = 1 -> Habilita Timer 2
                         ******* Prescaler 1:16*********
                         T2CKPS1 = 1;
                         T2CKPS0 = 1
                         ********************************/


INTCON = 0b11000000;     /*Configura o registrador INTCON
                         GIE = 1 (bit7) -> Habilita a interrupção global
                         PEIE = 1 (bit 6) -> Habilita a interrupção de periféricos*/

PIE1.TMR2IE = 1;         //Habilita a interrupção do Timer 2


TMR2 = 0;                //Inicia o registrador Timer 2
PR2 = 240;               //Inicia o registrador PR2

while(1)
      {

      }
}