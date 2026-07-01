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

char trata_teclas(void) //Função de tratamento de debounce e retorno para a tecla
{
short t;                //Declaração da variável 't'

t = varre_teclas();     //Chama a função varre_teclas e esta retorna um valor a 't'
if ((t != ' ') && (!tecla_pres)) //Se t tiver algum valor diferente de espaço
                                 //e variável tecla_pres for igual a '0'
   {
   tecla_pres = 1;               //Faz tecla_pres = '1'
   if (t != tecla)               /*Verifica se variável 't' é diferente da variável
                                 ...'tecla' para verificar se a tecla continua sendo
                                 ...pressionada*/
      {
      delay_ms(10);              //Estando pressionada, faz um atraso de 10ms
      if (varre_teclas() == t) return (t); //faz a varredura das teclas novamente
      }
   }
tecla_pres = 0;                //zera a variável tecla_pres
}

void main()
{

TRISB = 0x0F;            /*Direciona Bits menos significativos da porta B
                         ...como entrada e os mais significativos como saída*/
PORTB = 0x00;            //Limpa a porta B
OPTION_REG.F7 = 0;       //Habilita os resistores de Pull-up
ADCON1 = 0X07;           //Faz todas as entradas AD como entradas digitais (I/O)

Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0);   //Confiura o LCD
Lcd8_Cmd(LCD_CURSOR_OFF);                //Desliga o cursor
Lcd8_Out(1, 1, " TECLADO ACEPIC ");      //Escreve texto no LCD
Lcd8_Cmd(LCD_SECOND_ROW);                //Envia cursor para linha 2 do LCD

tecla_pres = 0;           //Limpa a variável tecla_pres
conta = 0;                //Limpa a variável conta

while(1) {
         tecla = trata_teclas();   /*Chama função trata_teclas() e esta retorna
                                   ...um valor armazenando em tecla*/
         if (tecla_pres)           //Se alguma tecla for pressionada
            {
            if (conta>=16)         //Se variável conta >= 16
               {
               conta = 0;          //Zera variável conta
               Lcd8_Out(2,1,"                "); //Limpa linha 2 do LCD
               Lcd8_Cmd(LCD_SECOND_ROW);         //Envia cursor para linha 2
               }
               conta++;            //Se variável conta < 16, incrementa conta
               Lcd8_Chr_Cp(tecla); //e mostra valor da tecla pressionada
            }
         tecla_pres = 0;           //zera variável tecla_pres
         }
}