unsigned short i;        //Variável de controle
char dado_recebido[40];  //Variável de armazenamento dos caracteres da serial
unsigned short x=0;      //Variável de controle

void Escreve_mem(short end, short dado)
{
I2C1_Start();              //Condição de Start
I2C1_Wr(0xA0);             //Envia byte ao I2C (Dispositivo + escrita)
I2C1_Wr(end);              //Envia byte ao I2C (endereço)
I2C1_Wr(dado);             //Envia byte de dado (dado a ser escrito)
I2C1_Stop();               //Condição de Stop
delay_ms(5);
}

short Le_mem(short end)
{
short leitura;
I2C1_Start();              //Condição de Start
I2C1_Wr(0xA0);             //Envia byte ao I2C (Dispositivo + escrita)
I2C1_Wr(end);              //Envia byte ao I2C (endereço)
I2C1_Repeated_Start();     //Condição de Restary
I2C1_Wr(0xA1);             //Envia byte ao I2C (Dispositivo + leitura)
leitura = I2C1_Rd(0u);     //Faz a leitura do dado (NO acknowledge)
I2C1_Stop();               //Condição de Stop
delay_ms(5);
}

void trata_serial()
{
   //Limpa a memória nos endereços 0 a 40
   for (i=0;i<40;i++) Escreve_mem(i,0xFF);
   
   //Escreve o conteúdo de dado_recebido na memória à partir do endereço 0
   for(i=0;i<=x;i++)
       Escreve_mem(i,dado_recebido[i]);

  //Limpa a matriz para não mostrar caracteres diferentes na impressão
  for (i=0;i<40;i++) dado_recebido[i] = '\0';
  UART1_Write_Text("Memoria gravada\r\n");        //Envia a mensagem para serial
  x=0;                                        //Zera a variável x
}

void main()
{
TRISB0_bit = 1;            //Faz o pino 0 da porta B como entrada

I2C1_Init(100000);         //Inicializa a I2C com 100KHz

UART1_init(19200);         //Incia a serial com baud rate de 19200

//Limpa a matriz para não mostrar caracteres diferentes na impressão
for (i=0;i<40;i++) dado_recebido[i] = '\0';

UART1_Write_Text("Memoria EEPROM - Comunicacao I2C\r\n");

while(1)
        {
         if (Button(&PORTB,0,150,0))        //Se botão B0 for pressionado
           {
           do
             {
             //Lê os dados da memória à partir do endereço 0
             dado_recebido[x] = Le_mem(x);
             x++;             //Incrementa a variável x

             } while (dado_recebido[x-1] != 0x0D);    //até que o valor lido seja <enter>
             UART1_Write_Text(dado_recebido);         //Imprime o conteudo lido
             x=0;                                     //Zera a variável x
           }
        if (UART1_Data_Ready())             //Se existir um caractere no buffer da serial
             {
             dado_recebido[x] = UART1_Read();           /*O caractere será lido e colocado na posi-
                                                        ...ção indicada pela variável x matriz 'dado_recebido' */
             x++;                                       //Incrementa a variável x
             if (dado_recebido[x-1] == 0x0D)            /*Verifica se o caractere recebido na posição
                                              ...anterior ao incremento da variável x é igual
                                              ...a 0x0D (código hexa para o ASCII <enter> */
                {
                trata_serial();              //Sendo 0x0D, vai para a função trata_serial
                x = 0;                         /*Reinicializa a variável x, consequentemente
                                             ...o posicionamento da matriz*/
                }
            }
        }
}