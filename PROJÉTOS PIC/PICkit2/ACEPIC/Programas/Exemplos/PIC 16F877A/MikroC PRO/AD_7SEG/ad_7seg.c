unsigned short v, por1, por2, por3, por4; //Variáveis de controle e de armazenamento
unsigned int ad,adc;                      //Variáveis de armazenamento da conversão AD

/*Matriz de 10 posições contendo o valor a ser enviado para a porta D a fim de
  mostrar o dígito referente nos displays */
int digito[10] =
               {0b00111111, 	//Dígito 0
                0b00000110, 	//Dígito 1
                0b01011011, 	//Dígito 2
                0b01001111, 	//Dígito 3
                0b01100110, 	//Dígito 4
                0b01101101, 	//Dígito 5
                0b01111101, 	//Dígito 6
                0b00000111, 	//Dígito 7
                0b01111111, 	//Dígito 8
                0b01101111  	//Dígito 9
               };


void interrupt()
{
  v++;               		//Incrementa variável v
  if (v > 4) v = 1;  		//Se variável v for maior que 4, então atribui o valor 1 a ela

  switch (v) {
    case 1: PORTD = por1;  	//Coloca na PORTD o valor referente ao dígito 1
            PORTA = 0x04;  	//Aciona o primeiro display e desliga os demais
            break;
    case 2: PORTD = por2;  	//Coloca na PORTD o valor referente ao dígito 2
            PORTA = 0x08;  	//Aciona o segundo display e desliga os demais
            break;
    case 3: PORTD = por3;  	//Coloca na PORTD o valor referente ao dígito 3
            PORTA = 0x10;  	//Aciona o terceiro display e desliga os demais
            break;
    case 4: PORTD = por4;  	//Coloca na PORTD o valor referente ao dígito 4
            PORTA = 0x20;  	//Aciona o quarto display e desliga os demais
            break;
    }
  TMR0 = 100;          		//  Atribui o valor 100 ao  TMRO
  INTCON = 0x20;       		//  Zera TMR0IF e seta TMR0IE
}



void main()
{
  v = 0;           		//Zera a variável v

  ADCON1 = 0X0E;   		//Habilita somente o canal analógico 0

  OPTION_REG  = 0x84;   	//Configura o timer com prescaler de 16
  PORTA       	=   0;    	//Limpa a porta A
  TRISA       	=   1;    	//Aciona a porta A como saída
  PORTD      	=   0;    	//Limpa a porta D (todos os LEDS apagados)
  TRISD       	=   0;    	//Aciona a porta D como saída
  TMR0       	=   100;	//Inicializa o TMR0 para 1,25ms cada interrupção

  INTCON      	= 0xA0;	        //Habilita T0IE

  while(1)
          {
          ad = adc_read(0);    	//Faz a leitura do canal analógico e armazena em ad

          adc = ad/1000;        //divide o valor em ad por 1000
          por1 = digito[adc];   /*busca na matriz o dígito que será o resultado da
                                ...divisão acima e o coloca na variável por1*/
          adc = (ad/100) % 10;  /*divide o valor em ad por 100 e o resultado é
                                ...dividido por 10 e somente utilizado o resto da
                                ...última divisão.*/
          por2 = digito[adc];   /*busca na matriz o dígito que será o resultado da
                                ...divisão acima e o coloca na variável por2*/
          adc = (ad/10) % 10;   /*divide o valor em ad por 10 e o resultado é
                               	...dividido por 10 e somente utilizado o resto da
                                ...última divisão.*/
          por3 = digito[adc];   /*busca na matriz o dígito que será o resultado da
                                ...divisão acima e o coloca na variável por3*/
          adc = ad % 10;        /*divide o valor em ad por 10 e somente utilizado
                                ...o resto da última divisão.*/
          por4 = digito[adc];   /*busca na matriz o dígito que será o resultado da
                                ...divisão acima e o coloca na variável por4*/

          delay_ms(1000);       //Atraso de 1000ms ou 1 segundo
         }
}

