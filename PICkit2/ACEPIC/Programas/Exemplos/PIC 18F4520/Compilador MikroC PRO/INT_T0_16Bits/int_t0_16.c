short conta_10 = 0;     //Declara a variável de controle para o tempo de 10 segundos


void interrupt()         //Função de tratamento da interrupção
{
if (INTCON.TMR0IF == 1)  /*Ocorrendo o estouro no registrador TMR0, portanto, se
                         o flag TMR0IF for para 1, executa o bloco abaixo */
  {
  INTCON.TMR0IF = 0;     //Limpa o flag de interrupção do Timer 0
  TMR0H = 0x67;            //Valor inicial para a parte alta do registrador
  TMR0L = 0x6A;            //Valor Inicial para a parte baixa
  /*Inverte o estado dos 4 primeiros LED's, se estão acesos, serão apagados e
  vice-versa*/
  PORTD.RD0 = ~PORTD.RD0;
  PORTD.RD1 = ~PORTD.RD1;
  PORTD.RD2 = ~PORTD.RD2;
  PORTD.RD3 = ~PORTD.RD3;
  conta_10++;            /*Incrementa a variável de controle, caso não tenha
                         ...ocorrido a interrupção por 2 vezes*/
  if (conta_10 >= 2)     //Se ocorreu a interrupção por 2 vezes
     {
      /*Inverte o estado dos 4 últimos LED's, se estão acesos, serão apagados e
      vice-versa*/
      PORTD.RD4 = ~PORTD.RD4;
      PORTD.RD5 = ~PORTD.RD5;
      PORTD.RD6 = ~PORTD.RD6;
      PORTD.RD7 = ~PORTD.RD7;
      conta_10 = 0;      //Volta a zero a variável de controle de 10 segundos
     }
  }
}

void main()
{
TRISD = 0;               //Direciona toda a porta D como saída
PORTD = 0;               //Limpa a porta D apagando os LED's

T0CON = 0b10000111;      /*Configura o Registrador T0CON
                         TMR0ON = 1 -> Habilita o TIMER 0
                         T08BIT = 0 -> TIMER 0 no modo 16 bits
                         T0CS = 0 -> Incremento pelo ciclo de máquina
                                     ...0,5us para o cristal de 8MHz.
                         T0SE = 0 -> Incremento na borda de subida.
                         PSA = 0 -> Prescaler aplicado ao Timer 0
                         PS2, PS1 e PS0 = 1 -> Prescale = 1:256*/

INTCON = 0b10100000;     /*Configura o registrador INTCON
                         GIE = 1 (bit7) -> Habilita a interrupção global
                         TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                         TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */
                         
//Iniciar os registradores de contagem somente após as configurações.
//Para o valor 26474, temos o equivalente em hexadecimal: 0X676A
//A ordem das atribuições devem ser seguidas, primeiro o TMR0H e depois TMR0L
TMR0H = 0x67;            //Valor inicial para a parte alta do registrador
TMR0L = 0x6A;            //Valor Inicial para a parte baixa
                         
while(1)                 //Loop principal
      {

      }
}