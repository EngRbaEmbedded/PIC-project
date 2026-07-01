//Definições dos bits da porta B
#define LIN1 PORTB.F0
#define LIN2 PORTB.F1
#define LIN3 PORTB.F2
#define LIN4 PORTB.F3
#define COL1 PORTB.F4
#define COL2 PORTB.F5
#define COL3 PORTB.F6
#define COL4 PORTB.F7

short tecla_pres;        //Variável de controle para tecla pressionada
char tecla;              //Variável para armazenar o valor da tecla pressionada
short conta;             //Variável de controle pra exibir tecla no LCD

char varre_teclas(void) //Função para tratamento e retorno da varredura das teclas
{
char key = ' ';        //Declara a variável key e a inicializa com um espaço
COL4 = 1;              //Desativa coluna 4
COL3 = 1;              //Desativa coluna 3
COL2 = 1;              //Desativa coluna 2
COL1 = 0;              //Ativa coluna 1
if (!LIN1) key = '1';  //Se botão linha 1 coluna 1 pressionado, variável key = 1
if (!LIN2) key = '4';  //Se botão linha 2 coluna 1 pressionado, variável key = 4
if (!LIN3) key = '7';  //Se botão linha 3 coluna 1 pressionado, variável key = 7
if (!LIN4) key = '*';  //Se botão linha 4 coluna 1 pressionado, variável key = *
COL1 = 1;              //Desativa coluna 1
COL2 = 0;              //Ativa coluna 2
if (!LIN1) key = '2';  //Se botão linha 1 coluna 2 pressionado, variável key = 2
if (!LIN2) key = '5';  //Se botão linha 2 coluna 2 pressionado, variável key = 5
if (!LIN3) key = '8';  //Se botão linha 3 coluna 2 pressionado, variável key = 8
if (!LIN4) key = '0';  //Se botão linha 4 coluna 2 pressionado, variável key = 0
COL2 = 1;              //Desativa coluna 2
COL3 = 0;              //Ativa coluna 3
if (!LIN1) key = '3';  //Se botão linha 1 coluna 3 pressionado, variável key = 3
if (!LIN2) key = '6';  //Se botão linha 2 coluna 3 pressionado, variável key = 6
if (!LIN3) key = '9';  //Se botão linha 3 coluna 3 pressionado, variável key = 9
if (!LIN4) key = '#';  //Se botão linha 4 coluna 3 pressionado, variável key = #
COL3 = 1;              //Desativa coluna 3
COL4 = 0;              //Ativa coluna 4
if (!LIN1) key = 'A';  //Se botão linha 1 coluna 4 pressionado, variável key = A
if (!LIN2) key = 'B';  //Se botão linha 2 coluna 4 pressionado, variável key = B
if (!LIN3) key = 'C';  //Se botão linha 3 coluna 4 pressionado, variável key = C
if (!LIN4) key = 'D';  //Se botão linha 4 coluna 4 pressionado, variável key = D
COL4 = 1;              //Desativa coluna 4

return(key);           //Retorna o valor armazenado na variável key
}

char trata_teclas(void)
{
int t;

t=varre_teclas();  //Verifica se há uma tecla pressionada
if((t != ' ') && (!tecla_pres)) //Se há tecla pressionada e o flag está apagado
{
   tecla_pres = 1; //ativa o flag
   if (t != tecla)
    // Se a tecla atual é diferente da anterior
   {
      //filtra o ruído de contato
      delay_ms(10);
      // Lê novamente as teclas e verifica
      // se a mesma tecla ainda está pressionada
      // caso positivo, retorna a tecla
      if (varre_teclas() == t) return (t);
   }
}
tecla_pres = 0; // se não há tecla, retorna 0
}