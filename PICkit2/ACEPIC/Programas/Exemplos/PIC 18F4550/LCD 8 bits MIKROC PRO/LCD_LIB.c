#define D_EN TRISE.F1  	//Define a direção do pino 1 da porta E como D_EN
#define D_RS TRISE.F0  	//Define a direção do pino 0 da porta E como D_RS

#define EN PORTE.F1    	//Define o pino 1 da porta E como EN
#define RS PORTE.F0    	//Define o pino 0 da porta E como RS

void LCD_COMANDO(unsigned short cmd)
{
PORTD = cmd; 		//Coloca o conteúdo da variável cmd em toda porta D

/*Abaixo teremos o pulso no pino EN (pino 1 da porta E), onde na transição
do nível lógico 1 para o nível lógico 0, o conteúdo do barramento (PORTD) será
passado ao LCD */
EN = 1;      			//Faz pino 1 da porta E em nível lógico 1
EN = 0;     			//Faz pino 0 da porta E em nível lógico 0
}

void LCD_ENVIA_BYTE (unsigned short control, unsigned short dado)
{
RS = 0;              			//Faz o pino 0 da porta D igual a 0
RS = control;            		/*Faz com que o pino 0 da porta D tenha o valor igual
                     			...a variável control*/
delay_us(100);       		//Atraso de 100us
EN = 0;              		//Faz o pino 1 da porta D igual a 0;

LCD_COMANDO(dado);   	/*Chama a rotina LCD_COMANDO enviando o conteúdo
                                   ...da variável dado*/
}

void LCD_INI()  		//Inicialização do display
{
unsigned short conta;  	//Variável de controle para o laço for

TRISD = 0;    			//Direciona porta D como saída
D_RS = 0;     			//Direciona pino 0 da porta E como saída
D_EN = 0;     			//Direciona pino 1 da porta E como saída
PORTD = 0;    			//Faz porta D toda em nível 0
RS = 0;       			//Faz pino 0 da porta E em nível 0
EN = 0;       			//Faz pino 1 da porta E em nível 0
delay_ms(15);                       	 //15ms iniciais

for (conta = 1; conta <= 3; conta++) 		/*laço for para envio do comando 0x30
                                     				...por 3 vezes*/
    {
    LCD_COMANDO(0X30);      /*envia o valor 0x30 para a função LCD_COMANDO
                       			  ...lá, enviaremos o comando para o barramento*/
    delay_ms(5);       		//atraso de 5 ms
    }
LCD_COMANDO(0x38);    	/*Envio do comando 0x38. Informado ao display que
                       			...trabalharemos no modo 8 vias de dados com 2 linhas
                       			...e matriz de 7x5*/
LCD_COMANDO(0x01);     	//Envio do comando 0x01 para limpeza do LCD
delay_ms(2);           		//Atraso de 2 ms
LCD_COMANDO(0X0C);    	/*Envio do comando 0xC0. Informando que o display deve
                       			...ser inicializado com habilitação da visualização dos
                       			...caracteres, com o cursor invisível (não habilitado) e
                       			..desativando o cursor piscante*/
LCD_COMANDO(0X06);    	/*Envio do comando 0x06. Informando que o modo de
                                               ...operação será automático com deslocamento para a
                                   …direita*/
delay_ms(5);           		//atraso de 5ms
}

void LCD_Write(unsigned int linha, unsigned int col,unsigned char *txt)
{
if (linha == 1)                      			//Se a variável linha = 1, então
    LCD_ENVIA_BYTE(0,0x80+(col-1));  	/*...chama a função LCD_ENVIA_BYTE para
                                     				...que o cursor seja posicionado no
                                                                      ...endereço 0x80 + o valor da variável
                                                                      ...col - 1*/
if (linha == 2)                      			//Se a variável linha = 2, então
    LCD_ENVIA_BYTE(0,0xC0+(col-1));  	/*...chama a função LCD_ENVIA_BYTE para
                                     				...que o cursor seja posicionado no
                                                                      ...endereço 0xC0 + o valor da variável
                                                                       ...col - 1*/
do                                   			//Inicia o laço do...while
  {
  LCD_ENVIA_BYTE(1,*txt);	//Chama a função LCD_Escreve com o apontamento
  *txt++;                            	//...da variável txt
  } while (*txt != '\0');            	/*...até que o apontamento da variável encontre um valor
                                              ... nulo (\0)*/
}
void LCD_Clr()
{
LCD_ENVIA_BYTE(0,0X01);    //Chama a variável LCD_ENVIA_BYTE para enviar
                           		//...o valor 0 para escrita do comando de limpeza
                           		//...do LCD (0x01)
Delay_ms(2);			/*Atraso de 2ms necessário para o correta limpeza do
                                   …LCD*/
}

void LCD_ch(unsigned int linha, unsigned int col,short ch)
{
if (linha == 1)                      			//Se a variável linha = 1, então
    LCD_ENVIA_BYTE(0,0x80+(col-1));  	/*...chama a função LCD_ENVIA_BYTE para
                                     				...que o cursor seja posicionado no
                                                                      ...endereço 0x80 + o valor da variável
                                                                       ...col - 1*/
if (linha == 2)                      			//Se a variável linha = 2, então
    LCD_ENVIA_BYTE(0,0xC0+(col-1));  	/*...chama a função LCD_ENVIA_BYTE para
                                     				...que o cursor seja posicionado no
                                                                       ...endereço 0xC0 + o valor da variável
                                                                      ...col - 1*/

LCD_ENVIA_BYTE(1,ch);                	/*Chama a função LCD_ENVIA_BYTE para enviar
                                     			...o valor 1 para escrita de um caracter
                                     			...somente no LCD*/
}
