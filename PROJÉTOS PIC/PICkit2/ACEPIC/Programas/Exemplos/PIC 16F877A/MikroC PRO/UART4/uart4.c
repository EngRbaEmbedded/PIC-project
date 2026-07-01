char rec[4];        	//Matriz de 4 posições para receber as strings
short i;           	//Responsável pelo posicionamento da matriz
short buff;             //Armazena os dados recebidos da UART

void trata_serial()	//Função para tratamento dos caracteres recebidos pela serial
{
/*Faz a comparação dos caracteres recebidos e armazenados em cada posição da
matriz rec */
if ((rec[0] == 'L') && (rec[1] == 'D') && (rec[2] == '1'))

   PORTD.F0 = 1;   //Se as condições acima forem satisfeitas, acende o LED1

/*Faz a comparação dos caracteres recebidos e armazenados em cada posição da
matriz rec */
if ((rec[0] == 'D') && (rec[1] == 'L') && (rec[2] == '1'))

   PORTD.F0 = 0;   //Se as condições acima forem satisfeitas, acende o LED1
}

void main()
{
TRISD = 0x00;      //Direciona a porta D toda como saída
PORTD = 0x00;      //Limpa a porta D

Uart1_Init(9600); //Inicializa USART (8 bits, baud rate 9600, sem paridade..)
delay_ms(100);    //Atraso de 100ms para estabilizar a USART

i = 0;            //Zera a variável i

while(1)
     {
     if (Uart1_Data_ready())   //Se algum dado for recebido
        {
        buff = Uart1_Read();   //Guarda o dado na variável buff
        UART1_Write(buff);     //Reenvia o dado pela serial
        rec[i] = buff;         //Armazena na posição i da matriz
        i++;                   //Incrementa a variável i

        if (buff==0x0d)        //Se o dado recebido for 0x0d (Enter)
           {
            trata_serial();    //Desvia para a função trata_serial()
            i=0;               //Zera a variável i
           }
        }
     }
}

