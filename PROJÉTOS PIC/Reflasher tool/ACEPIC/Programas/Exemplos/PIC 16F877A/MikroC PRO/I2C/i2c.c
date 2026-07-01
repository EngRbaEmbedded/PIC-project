void main()
{
  PORTD = 0;             	//Limpa a porta D
  TRISD = 0;             	//Direciona a porta D como saída.

  I2C1_Init(100000);      	//Inicializa a I2C com 100KHz
  I2C1_Start();           	//Envia sinal de 'start' ao barramento I2C
  I2C1_Wr(0xA0);          	//Envia byte de escrita na EEPROM
  I2C1_Wr(2);             	//Envia byte com endereço de escrita na EEPROM
  I2C1_Wr(0xAA);          	//Envia o dado a ser escrito no endereço acima
  I2C1_Stop();            	//Finaliza a comunicação

  Delay_ms(100);         	//Atraso de 100ms

  I2C1_Start();           	//Envia sinal de 'start' ao barramento I2C
  I2C1_Wr(0xA0);          	//Envia byte de escrita na EEPROM
  I2C1_Wr(2);             	//Envia byte com endereço de escrita na EEPROM
  I2C1_Repeated_Start();  	//Envia um sinal para repetição do 'start'
  I2C1_Wr(0xA1);          	//Envia byte de leitura na EEPROM
  PORTD = I2C1_Rd(0u);    	/*Faz a leitura no endereço enviado acima (sem ACK) e
                         	...envia o dado lido para a porta D.*/
  I2C1_Stop();            	//Finaliza a comunicação
  
while(1);
}

