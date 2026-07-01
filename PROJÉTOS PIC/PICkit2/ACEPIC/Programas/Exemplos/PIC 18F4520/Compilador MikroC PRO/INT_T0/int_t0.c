short conta_500 = 0, conta_1000 = 0; //Variáveis de controle para contagem com o Timer 0


void interrupt()         //Função de tratamento da interrupção
{
if (INTCON.TMR0IF == 1)  /*Ocorrendo o estouro no registrador TMR0, portanto, se
                              o flag TMR0IF for para 1, executa o bloco abaixo */
  {
  INTCON.TMR0IF = 0;     //Limpa o flag de interrupção do Timer 0
  TMR0L = 61;            //re-armazena o valor inicial do Timer 0
  asm{nop};
  asm{nop};
  asm{nop};
  asm{nop};
  //Delay_us(30);


  if (conta_500 >= 20)   //Se ocorreu a interrupção por 20 vezes
     {
      PORTD.RD1 = ~PORTD.RD1; /*Inverte a posição somente do pino 1 da porta D
                            ...onde se encontra conectado o led L1*/
      conta_500 = 0;        //Zera a variável de controle para 500ms
      conta_1000++;         //Incrementa a variável de controle para 1000ms
      if (conta_1000 >= 2)      //Se conta_1000 >= 2
          {
          PORTD.RD0 = ~PORTD.RD0;  /*Inverte a posição somente do pino 0 da porta D
                                 ...onde está conectado o led L2*/
          conta_1000 = 0;        //Zera a variável de controle para 1000ms
          }
      }
   conta_500++;                 /*Incrementa a variável de controle, caso não tenha
                                     ...ocorrido a interrupção por 20 vezes*/
   }
}


void main()
{
TRISD = 0;               //Direciona toda a porta D como saída
PORTD = 0;               //Limpa a porta D apagando os LED's

T0CON = 0b11000111;      /*Configura o Registrador T0CON
                         TMR0ON = 1 -> Habilita o TIMER 0
                         T08BIT = 1 -> TIMER 0 no modo 8 bits
                         T0CS = 0 -> Incremento pelo ciclo de máquina
                                     ...0,5us para o cristal de 8MHz.
                         T0SE = 0 -> Incremento na orda de subida.
                         PSA = 0 -> Prescale aplicado ao Timer 0
                         PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/

INTCON = 0b10100000;     /*Configura o registrador INTCON
                         GIE = 1 (bit7) -> Habilita a interrupção global
                         TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                         TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */

TMR0L = 61;              //Valor Inicial para o timer 0

while(1)
      {

      }
}