
_LCD_COMANDO:

;lcd_lib.c,7 :: 		void LCD_COMANDO(unsigned short cmd)
;lcd_lib.c,9 :: 		PORTD = cmd; 		//Coloca o conteúdo da variável cmd em toda porta D
	MOVF        FARG_LCD_COMANDO_cmd+0, 0 
	MOVWF       PORTD+0 
;lcd_lib.c,14 :: 		EN = 1;      			//Faz pino 1 da porta E em nível lógico 1
	BSF         PORTE+0, 1 
;lcd_lib.c,15 :: 		EN = 0;     			//Faz pino 0 da porta E em nível lógico 0
	BCF         PORTE+0, 1 
;lcd_lib.c,16 :: 		}
	RETURN      0
; end of _LCD_COMANDO

_LCD_ENVIA_BYTE:

;lcd_lib.c,18 :: 		void LCD_ENVIA_BYTE (unsigned short control, unsigned short dado)
;lcd_lib.c,20 :: 		RS = 0;              			//Faz o pino 0 da porta D igual a 0
	BCF         PORTE+0, 0 
;lcd_lib.c,22 :: 		...a variável control*/
	BTFSC       FARG_LCD_ENVIA_BYTE_control+0, 0 
	GOTO        L__LCD_ENVIA_BYTE29
	BCF         PORTE+0, 0 
	GOTO        L__LCD_ENVIA_BYTE30
L__LCD_ENVIA_BYTE29:
	BSF         PORTE+0, 0 
L__LCD_ENVIA_BYTE30:
;lcd_lib.c,23 :: 		delay_us(100);       		//Atraso de 100us
	MOVLW       66
	MOVWF       R13, 0
L_LCD_ENVIA_BYTE0:
	DECFSZ      R13, 1, 1
	BRA         L_LCD_ENVIA_BYTE0
	NOP
;lcd_lib.c,24 :: 		EN = 0;              		//Faz o pino 1 da porta D igual a 0;
	BCF         PORTE+0, 1 
;lcd_lib.c,27 :: 		...da variável dado*/
	MOVF        FARG_LCD_ENVIA_BYTE_dado+0, 0 
	MOVWF       FARG_LCD_COMANDO_cmd+0 
	CALL        _LCD_COMANDO+0, 0
;lcd_lib.c,28 :: 		}
	RETURN      0
; end of _LCD_ENVIA_BYTE

_LCD_INI:

;lcd_lib.c,30 :: 		void LCD_INI()  		//Inicialização do display
;lcd_lib.c,34 :: 		TRISD = 0;    			//Direciona porta D como saída
	CLRF        TRISD+0 
;lcd_lib.c,35 :: 		D_RS = 0;     			//Direciona pino 0 da porta E como saída
	BCF         TRISE+0, 0 
;lcd_lib.c,36 :: 		D_EN = 0;     			//Direciona pino 1 da porta E como saída
	BCF         TRISE+0, 1 
;lcd_lib.c,37 :: 		PORTD = 0;    			//Faz porta D toda em nível 0
	CLRF        PORTD+0 
;lcd_lib.c,38 :: 		RS = 0;       			//Faz pino 0 da porta E em nível 0
	BCF         PORTE+0, 0 
;lcd_lib.c,39 :: 		EN = 0;       			//Faz pino 1 da porta E em nível 0
	BCF         PORTE+0, 1 
;lcd_lib.c,40 :: 		delay_ms(15);                       	 //15ms iniciais
	MOVLW       39
	MOVWF       R12, 0
	MOVLW       245
	MOVWF       R13, 0
L_LCD_INI1:
	DECFSZ      R13, 1, 1
	BRA         L_LCD_INI1
	DECFSZ      R12, 1, 1
	BRA         L_LCD_INI1
;lcd_lib.c,43 :: 		...por 3 vezes*/
	MOVLW       1
	MOVWF       LCD_INI_conta_L0+0 
L_LCD_INI2:
	MOVF        LCD_INI_conta_L0+0, 0 
	SUBLW       3
	BTFSS       STATUS+0, 0 
	GOTO        L_LCD_INI3
;lcd_lib.c,46 :: 		...lá, enviaremos o comando para o barramento*/
	MOVLW       48
	MOVWF       FARG_LCD_COMANDO_cmd+0 
	CALL        _LCD_COMANDO+0, 0
;lcd_lib.c,47 :: 		delay_ms(5);       		//atraso de 5 ms
	MOVLW       13
	MOVWF       R12, 0
	MOVLW       251
	MOVWF       R13, 0
L_LCD_INI5:
	DECFSZ      R13, 1, 1
	BRA         L_LCD_INI5
	DECFSZ      R12, 1, 1
	BRA         L_LCD_INI5
	NOP
	NOP
;lcd_lib.c,43 :: 		...por 3 vezes*/
	INCF        LCD_INI_conta_L0+0, 1 
;lcd_lib.c,48 :: 		}
	GOTO        L_LCD_INI2
L_LCD_INI3:
;lcd_lib.c,51 :: 		...e matriz de 7x5*/
	MOVLW       56
	MOVWF       FARG_LCD_COMANDO_cmd+0 
	CALL        _LCD_COMANDO+0, 0
;lcd_lib.c,52 :: 		LCD_COMANDO(0x01);     	//Envio do comando 0x01 para limpeza do LCD
	MOVLW       1
	MOVWF       FARG_LCD_COMANDO_cmd+0 
	CALL        _LCD_COMANDO+0, 0
;lcd_lib.c,53 :: 		delay_ms(2);           		//Atraso de 2 ms
	MOVLW       6
	MOVWF       R12, 0
	MOVLW       48
	MOVWF       R13, 0
L_LCD_INI6:
	DECFSZ      R13, 1, 1
	BRA         L_LCD_INI6
	DECFSZ      R12, 1, 1
	BRA         L_LCD_INI6
	NOP
;lcd_lib.c,57 :: 		..desativando o cursor piscante*/
	MOVLW       12
	MOVWF       FARG_LCD_COMANDO_cmd+0 
	CALL        _LCD_COMANDO+0, 0
;lcd_lib.c,60 :: 		…direita*/
	MOVLW       6
	MOVWF       FARG_LCD_COMANDO_cmd+0 
	CALL        _LCD_COMANDO+0, 0
;lcd_lib.c,61 :: 		delay_ms(5);           		//atraso de 5ms
	MOVLW       13
	MOVWF       R12, 0
	MOVLW       251
	MOVWF       R13, 0
L_LCD_INI7:
	DECFSZ      R13, 1, 1
	BRA         L_LCD_INI7
	DECFSZ      R12, 1, 1
	BRA         L_LCD_INI7
	NOP
	NOP
;lcd_lib.c,62 :: 		}
	RETURN      0
; end of _LCD_INI

_LCD_Write:

;lcd_lib.c,64 :: 		void LCD_Write(unsigned int linha, unsigned int col,unsigned char *txt)
;lcd_lib.c,66 :: 		if (linha == 1)                      			//Se a variável linha = 1, então
	MOVLW       0
	XORWF       FARG_LCD_Write_linha+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__LCD_Write31
	MOVLW       1
	XORWF       FARG_LCD_Write_linha+0, 0 
L__LCD_Write31:
	BTFSS       STATUS+0, 2 
	GOTO        L_LCD_Write8
;lcd_lib.c,70 :: 		...col - 1*/
	CLRF        FARG_LCD_ENVIA_BYTE_control+0 
	DECF        FARG_LCD_Write_col+0, 0 
	MOVWF       R0 
	MOVF        R0, 0 
	ADDLW       128
	MOVWF       FARG_LCD_ENVIA_BYTE_dado+0 
	CALL        _LCD_ENVIA_BYTE+0, 0
L_LCD_Write8:
;lcd_lib.c,71 :: 		if (linha == 2)                      			//Se a variável linha = 2, então
	MOVLW       0
	XORWF       FARG_LCD_Write_linha+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__LCD_Write32
	MOVLW       2
	XORWF       FARG_LCD_Write_linha+0, 0 
L__LCD_Write32:
	BTFSS       STATUS+0, 2 
	GOTO        L_LCD_Write9
;lcd_lib.c,75 :: 		...col - 1*/
	CLRF        FARG_LCD_ENVIA_BYTE_control+0 
	DECF        FARG_LCD_Write_col+0, 0 
	MOVWF       R0 
	MOVF        R0, 0 
	ADDLW       192
	MOVWF       FARG_LCD_ENVIA_BYTE_dado+0 
	CALL        _LCD_ENVIA_BYTE+0, 0
L_LCD_Write9:
;lcd_lib.c,76 :: 		do                                   			//Inicia o laço do...while
L_LCD_Write10:
;lcd_lib.c,78 :: 		LCD_ENVIA_BYTE(1,*txt);	//Chama a função LCD_Escreve com o apontamento
	MOVLW       1
	MOVWF       FARG_LCD_ENVIA_BYTE_control+0 
	MOVFF       FARG_LCD_Write_txt+0, FSR0L
	MOVFF       FARG_LCD_Write_txt+1, FSR0H
	MOVF        POSTINC0+0, 0 
	MOVWF       FARG_LCD_ENVIA_BYTE_dado+0 
	CALL        _LCD_ENVIA_BYTE+0, 0
;lcd_lib.c,79 :: 		*txt++;                            	//...da variável txt
	INFSNZ      FARG_LCD_Write_txt+0, 1 
	INCF        FARG_LCD_Write_txt+1, 1 
;lcd_lib.c,81 :: 		... nulo (\0)*/
	MOVFF       FARG_LCD_Write_txt+0, FSR0L
	MOVFF       FARG_LCD_Write_txt+1, FSR0H
	MOVF        POSTINC0+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_LCD_Write10
;lcd_lib.c,82 :: 		}
	RETURN      0
; end of _LCD_Write

_LCD_Clr:

;lcd_lib.c,83 :: 		void LCD_Clr()
;lcd_lib.c,85 :: 		LCD_ENVIA_BYTE(0,0X01);    //Chama a variável LCD_ENVIA_BYTE para enviar
	CLRF        FARG_LCD_ENVIA_BYTE_control+0 
	MOVLW       1
	MOVWF       FARG_LCD_ENVIA_BYTE_dado+0 
	CALL        _LCD_ENVIA_BYTE+0, 0
;lcd_lib.c,89 :: 		…LCD*/
	MOVLW       6
	MOVWF       R12, 0
	MOVLW       48
	MOVWF       R13, 0
L_LCD_Clr13:
	DECFSZ      R13, 1, 1
	BRA         L_LCD_Clr13
	DECFSZ      R12, 1, 1
	BRA         L_LCD_Clr13
	NOP
;lcd_lib.c,90 :: 		}
	RETURN      0
; end of _LCD_Clr

_LCD_ch:

;lcd_lib.c,92 :: 		void LCD_ch(unsigned int linha, unsigned int col,short ch)
;lcd_lib.c,94 :: 		if (linha == 1)                      			//Se a variável linha = 1, então
	MOVLW       0
	XORWF       FARG_LCD_ch_linha+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__LCD_ch33
	MOVLW       1
	XORWF       FARG_LCD_ch_linha+0, 0 
L__LCD_ch33:
	BTFSS       STATUS+0, 2 
	GOTO        L_LCD_ch14
;lcd_lib.c,98 :: 		...col - 1*/
	CLRF        FARG_LCD_ENVIA_BYTE_control+0 
	DECF        FARG_LCD_ch_col+0, 0 
	MOVWF       R0 
	MOVF        R0, 0 
	ADDLW       128
	MOVWF       FARG_LCD_ENVIA_BYTE_dado+0 
	CALL        _LCD_ENVIA_BYTE+0, 0
L_LCD_ch14:
;lcd_lib.c,99 :: 		if (linha == 2)                      			//Se a variável linha = 2, então
	MOVLW       0
	XORWF       FARG_LCD_ch_linha+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__LCD_ch34
	MOVLW       2
	XORWF       FARG_LCD_ch_linha+0, 0 
L__LCD_ch34:
	BTFSS       STATUS+0, 2 
	GOTO        L_LCD_ch15
;lcd_lib.c,103 :: 		...col - 1*/
	CLRF        FARG_LCD_ENVIA_BYTE_control+0 
	DECF        FARG_LCD_ch_col+0, 0 
	MOVWF       R0 
	MOVF        R0, 0 
	ADDLW       192
	MOVWF       FARG_LCD_ENVIA_BYTE_dado+0 
	CALL        _LCD_ENVIA_BYTE+0, 0
L_LCD_ch15:
;lcd_lib.c,107 :: 		...somente no LCD*/
	MOVLW       1
	MOVWF       FARG_LCD_ENVIA_BYTE_control+0 
	MOVF        FARG_LCD_ch_ch+0, 0 
	MOVWF       FARG_LCD_ENVIA_BYTE_dado+0 
	CALL        _LCD_ENVIA_BYTE+0, 0
;lcd_lib.c,108 :: 		}
	RETURN      0
; end of _LCD_ch

_main:

;LCD_8B_1.c,3 :: 		void main()
;LCD_8B_1.c,6 :: 		ADCON1 = 0XFF;                 	//Desliga todos os conversores AD
	MOVLW       255
	MOVWF       ADCON1+0 
;LCD_8B_1.c,8 :: 		LCD_INI();                       	//Chama a função LCD_INI
	CALL        _LCD_INI+0, 0
;LCD_8B_1.c,9 :: 		LCD_Write(1,5,"ACEPIC");      //Chama a função LCD_Write para escrever a
	MOVLW       1
	MOVWF       FARG_LCD_Write_linha+0 
	MOVLW       0
	MOVWF       FARG_LCD_Write_linha+1 
	MOVLW       5
	MOVWF       FARG_LCD_Write_col+0 
	MOVLW       0
	MOVWF       FARG_LCD_Write_col+1 
	MOVLW       ?lstr1_LCD_8B_1+0
	MOVWF       FARG_LCD_Write_txt+0 
	MOVLW       hi_addr(?lstr1_LCD_8B_1+0)
	MOVWF       FARG_LCD_Write_txt+1 
	CALL        _LCD_Write+0, 0
;LCD_8B_1.c,12 :: 		LCD_Write(2,2,"TEC. E TREIN.");  	//Chama a função LCD_Write para escrever a
	MOVLW       2
	MOVWF       FARG_LCD_Write_linha+0 
	MOVLW       0
	MOVWF       FARG_LCD_Write_linha+1 
	MOVLW       2
	MOVWF       FARG_LCD_Write_col+0 
	MOVLW       0
	MOVWF       FARG_LCD_Write_col+1 
	MOVLW       ?lstr2_LCD_8B_1+0
	MOVWF       FARG_LCD_Write_txt+0 
	MOVLW       hi_addr(?lstr2_LCD_8B_1+0)
	MOVWF       FARG_LCD_Write_txt+1 
	CALL        _LCD_Write+0, 0
;LCD_8B_1.c,15 :: 		delay_ms(2000);                  		//atraso de 2 segundos
	MOVLW       21
	MOVWF       R11, 0
	MOVLW       75
	MOVWF       R12, 0
	MOVLW       190
	MOVWF       R13, 0
L_main16:
	DECFSZ      R13, 1, 1
	BRA         L_main16
	DECFSZ      R12, 1, 1
	BRA         L_main16
	DECFSZ      R11, 1, 1
	BRA         L_main16
	NOP
;LCD_8B_1.c,16 :: 		while(1)                        		//Loop principal
L_main17:
;LCD_8B_1.c,18 :: 		LCD_Clr();                  	//Chama função LCD_Clr para limpeza do LCD
	CALL        _LCD_Clr+0, 0
;LCD_8B_1.c,19 :: 		for (i=1; i<=16; i++)       	//Laço for incrementando a variável i de 1 à 15
	MOVLW       1
	MOVWF       main_i_L0+0 
L_main19:
	MOVF        main_i_L0+0, 0 
	SUBLW       16
	BTFSS       STATUS+0, 0 
	GOTO        L_main20
;LCD_8B_1.c,21 :: 		LCD_Ch(1,i,'*');        	//Chama a função LCD_Ch para escrita de somente
	MOVLW       1
	MOVWF       FARG_LCD_ch_linha+0 
	MOVLW       0
	MOVWF       FARG_LCD_ch_linha+1 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_LCD_ch_col+0 
	MOVLW       0
	MOVWF       FARG_LCD_ch_col+1 
	MOVLW       42
	MOVWF       FARG_LCD_ch_ch+0 
	CALL        _LCD_ch+0, 0
;LCD_8B_1.c,24 :: 		delay_ms(50);           	//Atraso de 50ms
	MOVLW       130
	MOVWF       R12, 0
	MOVLW       221
	MOVWF       R13, 0
L_main22:
	DECFSZ      R13, 1, 1
	BRA         L_main22
	DECFSZ      R12, 1, 1
	BRA         L_main22
	NOP
	NOP
;LCD_8B_1.c,19 :: 		for (i=1; i<=16; i++)       	//Laço for incrementando a variável i de 1 à 15
	INCF        main_i_L0+0, 1 
;LCD_8B_1.c,25 :: 		}
	GOTO        L_main19
L_main20:
;LCD_8B_1.c,26 :: 		for (i=1; i<=16; i++)		//Laço for incrementando a variável i de 1 à 15
	MOVLW       1
	MOVWF       main_i_L0+0 
L_main23:
	MOVF        main_i_L0+0, 0 
	SUBLW       16
	BTFSS       STATUS+0, 0 
	GOTO        L_main24
;LCD_8B_1.c,28 :: 		LCD_Ch(2,i,'*');        	//Chama a função LCD_Ch para escrita de somente
	MOVLW       2
	MOVWF       FARG_LCD_ch_linha+0 
	MOVLW       0
	MOVWF       FARG_LCD_ch_linha+1 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_LCD_ch_col+0 
	MOVLW       0
	MOVWF       FARG_LCD_ch_col+1 
	MOVLW       42
	MOVWF       FARG_LCD_ch_ch+0 
	CALL        _LCD_ch+0, 0
;LCD_8B_1.c,31 :: 		delay_ms(50);           	//Atraso de 50ms
	MOVLW       130
	MOVWF       R12, 0
	MOVLW       221
	MOVWF       R13, 0
L_main26:
	DECFSZ      R13, 1, 1
	BRA         L_main26
	DECFSZ      R12, 1, 1
	BRA         L_main26
	NOP
	NOP
;LCD_8B_1.c,26 :: 		for (i=1; i<=16; i++)		//Laço for incrementando a variável i de 1 à 15
	INCF        main_i_L0+0, 1 
;LCD_8B_1.c,32 :: 		}
	GOTO        L_main23
L_main24:
;LCD_8B_1.c,33 :: 		delay_ms(500); 		   //Atraso de 50ms
	MOVLW       6
	MOVWF       R11, 0
	MOVLW       19
	MOVWF       R12, 0
	MOVLW       173
	MOVWF       R13, 0
L_main27:
	DECFSZ      R13, 1, 1
	BRA         L_main27
	DECFSZ      R12, 1, 1
	BRA         L_main27
	DECFSZ      R11, 1, 1
	BRA         L_main27
	NOP
	NOP
;LCD_8B_1.c,34 :: 		LCD_Clr();                  	   //Chama função LCD_Clr para limpeza do LCD
	CALL        _LCD_Clr+0, 0
;LCD_8B_1.c,35 :: 		LCD_Write(1,5,"ACEPIC");    //Chama a função LCD_Write para escrever a
	MOVLW       1
	MOVWF       FARG_LCD_Write_linha+0 
	MOVLW       0
	MOVWF       FARG_LCD_Write_linha+1 
	MOVLW       5
	MOVWF       FARG_LCD_Write_col+0 
	MOVLW       0
	MOVWF       FARG_LCD_Write_col+1 
	MOVLW       ?lstr3_LCD_8B_1+0
	MOVWF       FARG_LCD_Write_txt+0 
	MOVLW       hi_addr(?lstr3_LCD_8B_1+0)
	MOVWF       FARG_LCD_Write_txt+1 
	CALL        _LCD_Write+0, 0
;LCD_8B_1.c,38 :: 		LCD_Write(2,2,"TEC. E TREIN.");  	//Chama a função LCD_Write para escrever a
	MOVLW       2
	MOVWF       FARG_LCD_Write_linha+0 
	MOVLW       0
	MOVWF       FARG_LCD_Write_linha+1 
	MOVLW       2
	MOVWF       FARG_LCD_Write_col+0 
	MOVLW       0
	MOVWF       FARG_LCD_Write_col+1 
	MOVLW       ?lstr4_LCD_8B_1+0
	MOVWF       FARG_LCD_Write_txt+0 
	MOVLW       hi_addr(?lstr4_LCD_8B_1+0)
	MOVWF       FARG_LCD_Write_txt+1 
	CALL        _LCD_Write+0, 0
;LCD_8B_1.c,41 :: 		delay_ms(2000);                  	//atraso de 2 segundos
	MOVLW       21
	MOVWF       R11, 0
	MOVLW       75
	MOVWF       R12, 0
	MOVLW       190
	MOVWF       R13, 0
L_main28:
	DECFSZ      R13, 1, 1
	BRA         L_main28
	DECFSZ      R12, 1, 1
	BRA         L_main28
	DECFSZ      R11, 1, 1
	BRA         L_main28
	NOP
;LCD_8B_1.c,42 :: 		}
	GOTO        L_main17
;LCD_8B_1.c,43 :: 		}
	GOTO        $+0
; end of _main
