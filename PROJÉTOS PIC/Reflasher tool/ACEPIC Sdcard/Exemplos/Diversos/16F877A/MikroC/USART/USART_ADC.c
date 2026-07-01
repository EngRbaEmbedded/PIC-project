unsigned int ad,adc;                    		//Variáveis de armazenamento da conversão AD

void main()
{
  ADCON1 = 0X0E;   		//Habilita somente o canal analógico 0

  Usart_Init(9600);    /*Inicializa a USART com um baudrate de 9600, 8 bits de
                       ...dados e sem paridade*/

  while(1)
          {
          ad = adc_read(0);    	//Faz a leitura do canal analógico e armazena em ad

          adc = ad/1000;        	//divide o valor em ad por 1000
          Usart_Write(adc+0x30);  //Envia para a serial o primeiro dígito

          adc = (ad/100) % 10;  	/*divide o valor em ad por 100 e o resultado é
                                	...dividido por 10 e somente utilizado o resto da
                                	...última divisão.*/
          Usart_Write(adc+0x30);  //Envia para a serial o segundo dígito

          adc = (ad/10) % 10;   	/*divide o valor em ad por 10 e o resultado é
                               		...dividido por 10 e somente utilizado o resto da
                                	...última divisão.*/
          Usart_Write(adc+0x30);  //Envia para a serial o terceiro dígito

          adc = ad % 10;        	/*divide o valor em ad por 10 e somente utilizado
                                	...o resto da última divisão.*/
          Usart_Write(adc+0x30);  //Envia para a serial o quarto dígito
          
          Usart_Write(0x0D);      //Envia para a serial o comando "enter"

          delay_ms(1000);       	//Atraso de 1000ms ou 1 segundo
         }
}
