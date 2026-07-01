char rec[4];        	//Matriz de 4 posições para receber as strings
short i;           	//Responsável pelo posicionamento da matriz

void trata_serial() 	//Função para tratamento dos caracteres recebidos pela serial
{
/*Faz a comparação dos caracteres recebidos e armazenados em cada posição da
matriz rec */
if ((rec[0] == 'L') && (rec[1] == 'D') && (rec[2] == '1'))

   RD0_bit = 1;    	//Se as condições acima forem satisfeitas, acende o LED1

/*Faz a comparação dos caracteres recebidos e armazenados em cada posição da
matriz rec */
if ((rec[0] == 'D') && (rec[1] == 'L') && (rec[2] == '1'))

   RD0_bit = 0;    	//Se as condições acima forem satisfeitas, acende o LED1
}

void main()
{
TRISD = 0x00;       			//Direciona a porta D toda como saída
PORTD = 0x00;       			//Limpa a porta D

UART1_Init(19200);			//Inicializa USART (8 bits, baud rate 9600, sem paridade..)

I = 0;                			//Zera a variável i

while(1) {
          if (UART1_Data_Ready())     	//Se existir um caractere no buffer da serial
             {
             rec[i] = UART1_Read();   	/*O caractere será lido e colocado na posi-
                                      	...ção indicada pela variável i matriz 'rec' */
             i++;                     	//Incrementa a variável i
             if (rec[i-1] == 0x0D)    	/*Verifica se o caractere recebido na posição
                                      	...anterior ao incremento da variável i é igual
                                      	...a 0x0D (código hexa para o ASCII <enter> */
                {
                trata_serial();      	//Sendo 0x0D, vai para a função trata_serial
                i = 0;                 	/*Reinicializa a variável i, consequentemente
                                     	...o posicionamento da matriz*/
                }
            }
         }
}
