//Variáveis de armazenamento para o tempo e dias
unsigned short segundo, minuto, hora, semana, dia, mes, ano;


void ds1307_init(void) //Função para inicialização do DS1307
{
I2C_Init(100000); //Inicializa a I2C com frequência de 100KHz
I2C_Start();      //Inicializa a comunicação I2C
I2C_Wr(0xD0);     //Comando de Escrita para o RTC
I2C_Wr(0x01);     //Endereço onde será inicializada a programação do relógio,
                  //neste caso é o endereço dos minutos.
I2C_Wr(0x00);     //Inicia com 0 em minutos
I2C_Wr(0x08);     //Inicia com 8 em horas
I2C_Wr(0x00);     //Inicia com Domingo
I2C_Wr(0x26);     //Inicia com o dia 26
I2C_Wr(0x06);     //Inicia com o mês 06
I2C_Wr(0x08);     //Inicia com o ano 2008
I2C_Stop();       //Finaliza a comunicação I2C

delay_ms(1);      //Atraso de 1ms

I2C_Start();      //Inicializa a comunicação I2C
I2C_Wr(0xD0);     //Comando de Escrita para o RTC
I2C_Wr(0x00);     //Endereço onde será feita a programação
I2C_Wr(0x00);     //Faz segundos = 0 e CH = 0, inicializando o oscilador
I2C_Stop();       //Finaliza a comunicação I2C
}

void ds1307_escreve()  //Função para escrita no DS1307
{
I2C_Start();      //Inicializa a comunicação I2C
I2C_Wr(0xD0);     //Comando de Escrita para o RTC (Ver Datasheet)
I2C_Wr(0x01);     //Endereço onde será inicializada a programção do relógio,
                  //neste caso é o endereço dos minutos.
I2C_Wr(minuto);   //Atualiza minutos
I2C_Wr(hora);     //Atualiza horas
I2C_Wr(0x00);     //
I2C_Wr(dia);      //Atualiza o dia
I2C_Wr(mes);      //Atualiza o mês
I2C_Wr(0x08);     //ano 2008
I2C_Stop();       //Finaliza a comunicação I2C
}

void ds1307_leitura()  //Função para escrita no DS1307
{
I2C_Start();           //Inicializa a comunicação I2C
I2C_Wr(0xD0);          //Comando de Escrita para o RTC (Ver Datasheet)
I2C_Wr(0x00);          //Endereço 00 início da leitura
I2C_Repeated_Start();  //Reinicializa a comunicação I2C, procedimento obrigatório
I2C_Wr(0xD1);          //Comando para a leitura do RTC
segundo = I2C_Rd(1);   //Faz a leitura do endereço 01
minuto = I2C_Rd(1);    //Faz a leitura do endereço 02
hora = I2C_Rd(1);      //Faz a leitura do endereço 03
semana = I2C_Rd(1);    //Faz a leitura do endereço 04
dia = I2C_Rd(1);       //Faz a leitura do endereço 05
mes = I2C_Rd(1);       //Faz a leitura do endereço 06
ano = I2C_Rd(0);       //Faz a leitura do endereço 07
I2C_Stop();            //Finaliza a comunicação I2C
}


/******************** Escreve a Hora e a Data no Display **********************/
void esc_LCD(unsigned short linha,unsigned short coluna )
{
unsigned short col;

col = coluna;


/*Quando lido do DS 1307 um valor, por exemplo 10 horas, esta variável conterá
a hora da seguinte maneira: 0x10. Sendo assim para mostrarmos no LCD, precisamos
'montar' esta variável para correta exibição no LCD, então para escrevermos a
hora 10, precisamos primeiramente enviar o casractere 0x31 e depois o caractere
0x30.
Sendo assim, o cálculo ((hora & 0xF0) >> 4) + 0x30) será o responsável por enviar
o caracter 0x30, ou seja, hora = 0b00010000 & 0b11110000 = 0b00010000 + 0b00110000
= 0b00010000 >> 4 = 0b00000001 + 0b00110000 = 0b00110001 = 0x31
O cálculo (hora & 0x0F) + 0x30) enviará o caractere 0x31, ou seja,
hora = 0b00010000 & 0b00001111 = 0b00000000 + 0b00110000 = 0b00110000 = 0x30.
Os outros cálculos seguem o mesmo padrão... É interessante verificar o datasheet
do DS1307 para maiores informações...
*/
Lcd8_Chr(linha,coluna,((hora & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha,coluna+1,(hora & 0x0F) + 0x30);
Lcd8_Chr(linha,coluna+2,':');
Lcd8_Chr(linha,coluna+3,((minuto & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha,coluna+4,(minuto & 0x0F) + 0x30);
Lcd8_Chr(linha,coluna+5,':');
Lcd8_Chr(linha,coluna+6,((segundo & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha,coluna+7,(segundo & 0x0F) + 0x30);

coluna = col;

Lcd8_Chr(linha+1,coluna,((dia & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha+1,coluna+1,(dia & 0x0F) + 0x30);
Lcd8_Chr(linha+1,coluna+2,'/');
Lcd8_Chr(linha+1,coluna+3,((mes & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha+1,coluna+4,(mes & 0x0F) + 0x30);
Lcd8_Chr(linha+1,coluna+5,'/');
Lcd8_Chr(linha+1,coluna+6,((ano & 0xF0) >> 4) + 0x30);
Lcd8_Chr(linha+1,coluna+7,(ano & 0x0F) + 0x30);
}

void main()
{
ADCON1 = 0X07;        //Desabilita todos os AD's

TRISB = 0b00001111;   /*Faz bits mais significativos da porta b como saída e
                      ...os menos significativos como entrada */
PORTB = 0b00000000;   //Limpa a porta B
OPTION_REG.F7 = 0;    //Habilita os resistores de Pull-Up

Lcd8_Config(&PORTE,&PORTD,0,1,2,7,6,5,4,3,2,1,0); //Configura o LCD
Lcd8_Cmd(LCD_CURSOR_OFF);                         //Desliga o Cursor
Lcd8_Out(1, 1, " RTC UTILIZANDO ");   //Escreve texto na linha 1 do LCD
Lcd8_Out(2, 1, "  I2C-DS1307    ");   //Escreve texto na linha 2 do LCD

ds1307_init();  //Chama função para a inicialização do RTC

delay_ms(2000);          //Atraso de 2000ms (2 segundos)

Lcd8_Cmd(LCD_CLEAR);     //Limpa o LCD
Lcd8_Out(1,1,"Hora: ");  //Escreve o texto na linha 1
Lcd8_Out(2,1,"Data: ");  //Escreve o texto na linha 2

while(1) {
          ds1307_leitura();  //Chama a função para leitura do DS1307
          esc_LCD(1,7);      /*chama a função para escrever as horas e o
                             ...calendário no LCD*/
          
          if (!PORTB.F0)            //Se pressionada a tecla 'A'
             {
             hora++;                //Incrementa hora
              /**** Ajuste para mostrar horas num intervalo de 0 à 23 horas ***/
             if (hora == 0x0A) hora = 0x10;
             if (hora == 0x1A) hora = 0x20;
             if (hora >= 0x24) hora = 0x00;

             ds1307_escreve();      //Escreve a hora ajustada no DS1307
             delay_ms(300);         //Delay de 300ms
             }
          if (!PORTB.F1)            //Se a tecla 'B' for pressionada
             {
             minuto++;              //Incrementa minuto
             /**** Ajuste p/ mostrar minutos num intervalo de 0 à 59 minutos ***/
             if (minuto == 0x0A) minuto = 0x10;
             if (minuto == 0x1A) minuto = 0x20;
             if (minuto == 0x2A) minuto = 0x30;
             if (minuto == 0x3A) minuto = 0x40;
             if (minuto == 0x4A) minuto = 0x50;
             if (minuto >= 0x60) minuto = 0x00;
             
             ds1307_escreve();      //Escreve os minutos ajustados no DS1307
             delay_ms(300);         //Delay de 300ms
             }
          if (!PORTB.F2)            //Se a tecla 'C' for pressionada
             {
             dia++;                 //Incrementa dia
             /**** Ajuste p/ mostrar dias num intervalo de 1 à 31 dias ***/
             if (dia == 0x0A) dia = 0x10;
             if (dia == 0x1A) dia = 0x20;
             if (dia == 0x2A) dia = 0x30;
             if (dia >= 0x32) dia = 0x01;
             ds1307_escreve();      //Escreve os dias ajustados no DS1307
             delay_ms(300);         //Delay de 300ms
             }
          if (!PORTB.F3)            //Se a tecla 'D' for pressionada
             {
             mes++;                 //Incrementa mes
             /**** Ajuste p/ mostrar mes num intervalo de 1 à 12 meses ***/
             if (mes == 0x0A) mes = 0x10;
             if (mes >= 0x13) mes = 0x01;
             ds1307_escreve();      //Escreve o mes ajustado no DS1307
             delay_ms(300);         //Atraso de 300ms
             }
          delay_ms(50);             //Atraso de 50ms
          }
}

