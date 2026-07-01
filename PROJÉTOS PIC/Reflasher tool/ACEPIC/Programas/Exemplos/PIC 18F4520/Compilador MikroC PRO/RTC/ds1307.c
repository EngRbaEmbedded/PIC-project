//Variáveis de armazenamento para o tempo e dias
unsigned short segundo, minuto, hora, semana, dia, mes, ano;

void ds1307_init(void) //Função para inicialização do DS1307
{
I2C1_Init(100000); //Inicializa a I2C com frequência de 100KHz
I2C1_Start();      //Inicializa a comunicação I2C
I2C1_Wr(0xD0);     //Comando de Escrita para o RTC
I2C1_Wr(0x01);     //Endereço onde será inicializada a programação do relógio,
                  //neste caso é o endereço dos minutos.
I2C1_Wr(0x00);     //Inicia com 0 em minutos
I2C1_Wr(0x08);     //Inicia com 8 em horas
I2C1_Wr(0x00);     //Inicia com Domingo
I2C1_Wr(0x01);     //Inicia com o dia 01
I2C1_Wr(0x01);     //Inicia com o mês 01
I2C1_Wr(0x10);     //Inicia com o ano 2010
I2C1_Stop();       //Finaliza a comunicação I2C

delay_ms(1);      //Atraso de 1ms

I2C1_Start();      //Inicializa a comunicação I2C
I2C1_Wr(0xD0);     //Comando de Escrita para o RTC
I2C1_Wr(0x00);     //Endereço onde será feita a programação
I2C1_Wr(0x00);     //Faz segundos = 0 e CH = 0, inicializando o oscilador
I2C1_Stop();       //Finaliza a comunicação I2C
}

void ds1307_escreve()  //Função para escrita no DS1307
{
I2C1_Start();      //Inicializa a comunicação I2C
I2C1_Wr(0xD0);     //Comando de Escrita para o RTC (Ver Datasheet)
I2C1_Wr(0x01);     //Endereço onde será inicializada a programção do relógio,
                  //neste caso é o endereço dos minutos.
I2C1_Wr(minuto);   //Atualiza minutos
I2C1_Wr(hora);     //Atualiza horas
I2C1_Wr(0x00);     //
I2C1_Wr(dia);      //Atualiza o dia
I2C1_Wr(mes);      //Atualiza o mês
I2C1_Wr(0x10);     //ano 2008
I2C1_Stop();       //Finaliza a comunicação I2C
}

void ds1307_leitura()  //Função para escrita no DS1307
{
I2C1_Start();          //Inicializa a comunicação I2C
I2C1_Wr(0xD0);         //Comando de Escrita para o RTC (Ver Datasheet)
I2C1_Wr(0x00);         //Endereço 00 início da leitura
I2C1_Repeated_Start(); //Reinicializa a comunicação I2C, procedimento obrigatório
I2C1_Wr(0xD1);         //Comando para a leitura do RTC
segundo = I2C1_Rd(1);  //Faz a leitura do endereço 01
minuto = I2C1_Rd(1);   //Faz a leitura do endereço 02
hora = I2C1_Rd(1);     //Faz a leitura do endereço 03
semana = I2C1_Rd(1);   //Faz a leitura do endereço 04
dia = I2C1_Rd(1);      //Faz a leitura do endereço 05
mes = I2C1_Rd(1);      //Faz a leitura do endereço 06
ano = I2C1_Rd(0);      //Faz a leitura do endereço 07
I2C1_Stop();           //Finaliza a comunicação I2C
}