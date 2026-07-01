
_main:
;i2c.c,1 :: 		void main()
;i2c.c,3 :: 		PORTD = 0;             	//Limpa a porta D
	CLRF       PORTD+0
;i2c.c,4 :: 		TRISD = 0;             	//Direciona a porta D como saída.
	CLRF       TRISD+0
;i2c.c,6 :: 		I2C1_Init(100000);      	//Inicializa a I2C com 100KHz
	MOVLW      20
	MOVWF      SSPADD+0
	CALL       _I2C1_Init+0
;i2c.c,7 :: 		I2C1_Start();           	//Envia sinal de 'start' ao barramento I2C
	CALL       _I2C1_Start+0
;i2c.c,8 :: 		I2C1_Wr(0xA0);          	//Envia byte de escrita na EEPROM
	MOVLW      160
	MOVWF      FARG_I2C1_Wr_data_+0
	CALL       _I2C1_Wr+0
;i2c.c,9 :: 		I2C1_Wr(2);             	//Envia byte com endereço de escrita na EEPROM
	MOVLW      2
	MOVWF      FARG_I2C1_Wr_data_+0
	CALL       _I2C1_Wr+0
;i2c.c,10 :: 		I2C1_Wr(0xAA);          	//Envia o dado a ser escrito no endereço acima
	MOVLW      170
	MOVWF      FARG_I2C1_Wr_data_+0
	CALL       _I2C1_Wr+0
;i2c.c,11 :: 		I2C1_Stop();            	//Finaliza a comunicação
	CALL       _I2C1_Stop+0
;i2c.c,13 :: 		Delay_ms(100);         	//Atraso de 100ms
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main0:
	DECFSZ     R13+0, 1
	GOTO       L_main0
	DECFSZ     R12+0, 1
	GOTO       L_main0
	DECFSZ     R11+0, 1
	GOTO       L_main0
	NOP
;i2c.c,15 :: 		I2C1_Start();           	//Envia sinal de 'start' ao barramento I2C
	CALL       _I2C1_Start+0
;i2c.c,16 :: 		I2C1_Wr(0xA0);          	//Envia byte de escrita na EEPROM
	MOVLW      160
	MOVWF      FARG_I2C1_Wr_data_+0
	CALL       _I2C1_Wr+0
;i2c.c,17 :: 		I2C1_Wr(2);             	//Envia byte com endereço de escrita na EEPROM
	MOVLW      2
	MOVWF      FARG_I2C1_Wr_data_+0
	CALL       _I2C1_Wr+0
;i2c.c,18 :: 		I2C1_Repeated_Start();  	//Envia um sinal para repetição do 'start'
	CALL       _I2C1_Repeated_Start+0
;i2c.c,19 :: 		I2C1_Wr(0xA1);          	//Envia byte de leitura na EEPROM
	MOVLW      161
	MOVWF      FARG_I2C1_Wr_data_+0
	CALL       _I2C1_Wr+0
;i2c.c,21 :: 		...envia o dado lido para a porta D.*/
	CLRF       FARG_I2C1_Rd_ack+0
	CALL       _I2C1_Rd+0
	MOVF       R0+0, 0
	MOVWF      PORTD+0
;i2c.c,22 :: 		I2C1_Stop();            	//Finaliza a comunicação
	CALL       _I2C1_Stop+0
;i2c.c,24 :: 		while(1);
L_main1:
	GOTO       L_main1
;i2c.c,25 :: 		}
	GOTO       $+0
; end of _main
