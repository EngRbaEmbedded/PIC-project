unsigned short conta, D1, D2, D3, D4; 	//Variáveis de controle e de armazenamento
unsigned int ad,adc;                    		//Variáveis de armazenamento da conversão AD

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
  conta++;               			//Incrementa variável v
  if (conta > 4) conta = 1;  		//Se variável v for maior que 4, então atribui o valor 1 a ela

  switch (conta) {
    case 1: PORTD = D1;  	//Coloca na PORTD o valor referente ao dígito 1
            PORTA = 0x00;  	//Aciona o primeiro display e desliga os demais
            PORTE = 0X01;
                break;
    case 2: PORTD = D2;  	//Coloca na PORTD o valor referente ao dígito 2
            PORTE = 0x02;  	//Aciona o segundo display e desliga os demais
                break;
    case 3: PORTD = D3;  	//Coloca na PORTD o valor referente ao dígito 3
            PORTE = 0x04;  	//Aciona o terceiro display e desliga os demais
                break;
    case 4: PORTD = D4;  	//Coloca na PORTD o valor referente ao dígito 4
            PORTE = 0X00;
            PORTA = 0x20;  	//Aciona o quarto display e desliga os demais
                break;
    }
  TMR0L = 100;          		//  Atribui o valor 100 ao  TMRO
  INTCON.TMR0IF = 0;
}

void main()
{
  conta = 0;           			//Zera a variável v

  ADCON1 = 0X0E;   		//Habilita somente o canal analógico 0

  PORTA       	=   0x00;    		//Limpa a porta A
  TRISA       	=   0x01;    		//Aciona a porta A como saída
  PORTD      	=   0x00;    		//Limpa a porta D (todos os LEDS apagados)
  TRISD       	=   0x00;    		//Aciona a porta D como saída
  TRISE         =   0x00;
  T0CON = 0b11000100;      /*Configura o Registrador T0CON
                                       TMR0ON = 1 -> Habilita o TIMER 0
                                       T08BIT = 1 -> TIMER 0 no modo 8 bits
                                       T0CS = 0 -> Incremento pelo ciclo de máquina
                                        ...0,5us para o cristal de 8MHz.
                                       T0SE = 0 -> Incremento na orda de subida.
                                       PSA = 0 -> Prescale aplicado ao Timer 0
                                       PS2 = 1, PS1 = 0 e PS0 = 0 -> Prescale = 1:32*/

  INTCON = 0b10100000;     /*Configura o registrador INTCON
                                     GIE = 1 (bit7) -> Habilita a interrupção global
                                     TMR0IE = 1 (bit 5)-> Habilita a interrupção do Timer 0
                                     TMR0IF = 0 (bit 2)-> Flag de interrupção do Timer 0 desligado */

  TMR0L = 100;                 //Valor Inicial para o timer 0


  while(1)
          {
          ad = adc_read(0);    	//Faz a leitura do canal analógico e armazena em ad

          adc = ad/1000;        	//divide o valor em ad por 1000
          D1 = digito[adc];   	/*busca na matriz o dígito que será o resultado da
                                		...divisão acima e o coloca na variável por1*/
          adc = (ad/100) % 10;  	/*divide o valor em ad por 100 e o resultado é
                                		...dividido por 10 e somente utilizado o resto da
                                		...última divisão.*/
          D2 = digito[adc];   	/*busca na matriz o dígito que será o resultado da
                                		...divisão acima e o coloca na variável por2*/
          adc = (ad/10) % 10;   	/*divide o valor em ad por 10 e o resultado é
                               		...dividido por 10 e somente utilizado o resto da
                                		...última divisão.*/
          D3 = digito[adc];   	/*busca na matriz o dígito que será o resultado da
                                		...divisão acima e o coloca na variável por3*/
          adc = ad % 10;        	/*divide o valor em ad por 10 e somente utilizado
                                		...o resto da última divisão.*/
          D4 = digito[adc];   	/*busca na matriz o dígito que será o resultado da
                                		...divisão acima e o coloca na variável por4*/

          delay_ms(1000);       	//Atraso de 1000ms ou 1 segundo
         }
}
