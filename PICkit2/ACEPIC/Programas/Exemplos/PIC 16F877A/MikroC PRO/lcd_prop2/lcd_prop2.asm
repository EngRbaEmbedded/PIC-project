
_LCD_COMANDO:
;lcd8.c,9 :: 		void LCD_COMANDO(unsigned short cmd)
;lcd8.c,11 :: 		PORTD = cmd; //Coloca o conteúdo da variável cmd em toda porta D
	MOVF       FARG_LCD_COMANDO_cmd+0, 0
	MOVWF      PORTD+0
;lcd8.c,16 :: 		EN = 1;      //Faz pino 1 da porta E em nível lógico 1
	BSF        PORTE+0, 1
;lcd8.c,17 :: 		EN = 0;      //Faz pino 0 da porta E em nível lógico 0
	BCF        PORTE+0, 1
;lcd8.c,18 :: 		}
	RETURN
; end of _LCD_COMANDO

_LCD_ENVIA_BYTE:
;lcd8.c,20 :: 		void LCD_ENVIA_BYTE (unsigned short end, unsigned short dado)
;lcd8.c,22 :: 		RS = 0;              //Faz o pino 0 da porta D igual a 0
	BCF        PORTE+0, 0
;lcd8.c,24 :: 		...a variável end*/
	BTFSC      FARG_LCD_ENVIA_BYTE_end+0, 0
	GOTO       L__LCD_ENVIA_BYTE28
	BCF        PORTE+0, 0
	GOTO       L__LCD_ENVIA_BYTE29
L__LCD_ENVIA_BYTE28:
	BSF        PORTE+0, 0
L__LCD_ENVIA_BYTE29:
;lcd8.c,25 :: 		delay_us(100);       //Atraso de 100us
	MOVLW      66
	MOVWF      R13+0
L_LCD_ENVIA_BYTE0:
	DECFSZ     R13+0, 1
	GOTO       L_LCD_ENVIA_BYTE0
	NOP
;lcd8.c,26 :: 		EN = 0;              //Faz o pino 1 da porta D igual a 0;
	BCF        PORTE+0, 1
;lcd8.c,27 :: 		LCD_COMANDO(dado);   //Chama a rotina LCD_COMANDO enviando o conteúdo da variável
	MOVF       FARG_LCD_ENVIA_BYTE_dado+0, 0
	MOVWF      FARG_LCD_COMANDO_cmd+0
	CALL       _LCD_COMANDO+0
;lcd8.c,30 :: 		}
	RETURN
; end of _LCD_ENVIA_BYTE

_LCD_INI:
;lcd8.c,32 :: 		void LCD_INI()  //Inicialização do display
;lcd8.c,36 :: 		TRISD = 0;    //Direciona porta D como saída
	CLRF       TRISD+0
;lcd8.c,37 :: 		D_RS = 0;     //Direciona pino 0 da porta E como saída
	BCF        TRISE+0, 0
;lcd8.c,38 :: 		D_EN = 0;     //Direciona pino 1 da porta E como saída
	BCF        TRISE+0, 1
;lcd8.c,40 :: 		PORTD = 0;    //Faz porta D toda em nível 0
	CLRF       PORTD+0
;lcd8.c,41 :: 		RS = 0;       //Faz pino 0 da porta E em nível 0
	BCF        PORTE+0, 0
;lcd8.c,42 :: 		EN = 0;       //Faz pino 1 da porta E em nível 0
	BCF        PORTE+0, 1
;lcd8.c,44 :: 		delay_ms(15);                        //15ms iniciais
	MOVLW      39
	MOVWF      R12+0
	MOVLW      245
	MOVWF      R13+0
L_LCD_INI1:
	DECFSZ     R13+0, 1
	GOTO       L_LCD_INI1
	DECFSZ     R12+0, 1
	GOTO       L_LCD_INI1
;lcd8.c,47 :: 		...por 3 vezes*/
	MOVLW      1
	MOVWF      LCD_INI_conta_L0+0
L_LCD_INI2:
	MOVF       LCD_INI_conta_L0+0, 0
	SUBLW      3
	BTFSS      STATUS+0, 0
	GOTO       L_LCD_INI3
;lcd8.c,49 :: 		LCD_COMANDO(0X30); //envia o valor 0x30 para a função LCD_COMANDO
	MOVLW      48
	MOVWF      FARG_LCD_COMANDO_cmd+0
	CALL       _LCD_COMANDO+0
;lcd8.c,51 :: 		delay_ms(5);       //atraso de 5 ms
	MOVLW      13
	MOVWF      R12+0
	MOVLW      251
	MOVWF      R13+0
L_LCD_INI5:
	DECFSZ     R13+0, 1
	GOTO       L_LCD_INI5
	DECFSZ     R12+0, 1
	GOTO       L_LCD_INI5
	NOP
	NOP
;lcd8.c,47 :: 		...por 3 vezes*/
	INCF       LCD_INI_conta_L0+0, 1
;lcd8.c,52 :: 		}
	GOTO       L_LCD_INI2
L_LCD_INI3:
;lcd8.c,54 :: 		LCD_COMANDO(0x38);
	MOVLW      56
	MOVWF      FARG_LCD_COMANDO_cmd+0
	CALL       _LCD_COMANDO+0
;lcd8.c,58 :: 		LCD_COMANDO(0x01);
	MOVLW      1
	MOVWF      FARG_LCD_COMANDO_cmd+0
	CALL       _LCD_COMANDO+0
;lcd8.c,60 :: 		delay_ms(1);           //Atraso de 1 ms
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_LCD_INI6:
	DECFSZ     R13+0, 1
	GOTO       L_LCD_INI6
	DECFSZ     R12+0, 1
	GOTO       L_LCD_INI6
	NOP
	NOP
;lcd8.c,62 :: 		LCD_COMANDO(0X0C);
	MOVLW      12
	MOVWF      FARG_LCD_COMANDO_cmd+0
	CALL       _LCD_COMANDO+0
;lcd8.c,67 :: 		LCD_COMANDO(0X06);
	MOVLW      6
	MOVWF      FARG_LCD_COMANDO_cmd+0
	CALL       _LCD_COMANDO+0
;lcd8.c,70 :: 		delay_ms(5);           //atraso de 5ms
	MOVLW      13
	MOVWF      R12+0
	MOVLW      251
	MOVWF      R13+0
L_LCD_INI7:
	DECFSZ     R13+0, 1
	GOTO       L_LCD_INI7
	DECFSZ     R12+0, 1
	GOTO       L_LCD_INI7
	NOP
	NOP
;lcd8.c,71 :: 		}
	RETURN
; end of _LCD_INI

_LCD_Write:
;lcd8.c,73 :: 		void LCD_Write(unsigned int linha, unsigned int col,unsigned char *txt)
;lcd8.c,75 :: 		if (linha == 1)                      //Se a variável linha = 1, então
	MOVLW      0
	XORWF      FARG_LCD_Write_linha+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__LCD_Write30
	MOVLW      1
	XORWF      FARG_LCD_Write_linha+0, 0
L__LCD_Write30:
	BTFSS      STATUS+0, 2
	GOTO       L_LCD_Write8
;lcd8.c,78 :: 		...0x80 + o valor da variável col - 1*/
	CLRF       FARG_LCD_ENVIA_BYTE_end+0
	DECF       FARG_LCD_Write_col+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	ADDLW      128
	MOVWF      FARG_LCD_ENVIA_BYTE_dado+0
	CALL       _LCD_ENVIA_BYTE+0
L_LCD_Write8:
;lcd8.c,79 :: 		if (linha == 2)                      //Se a variável linha = 2, então
	MOVLW      0
	XORWF      FARG_LCD_Write_linha+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__LCD_Write31
	MOVLW      2
	XORWF      FARG_LCD_Write_linha+0, 0
L__LCD_Write31:
	BTFSS      STATUS+0, 2
	GOTO       L_LCD_Write9
;lcd8.c,82 :: 		...0xC0 + o valor da variável col - 1*/
	CLRF       FARG_LCD_ENVIA_BYTE_end+0
	DECF       FARG_LCD_Write_col+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	ADDLW      192
	MOVWF      FARG_LCD_ENVIA_BYTE_dado+0
	CALL       _LCD_ENVIA_BYTE+0
L_LCD_Write9:
;lcd8.c,83 :: 		do                                   //Inicia o laço do...while
L_LCD_Write10:
;lcd8.c,85 :: 		LCD_ENVIA_BYTE(1,*txt);                 //Chama a função LCD_Escreve com o apontamento
	MOVLW      1
	MOVWF      FARG_LCD_ENVIA_BYTE_end+0
	MOVF       FARG_LCD_Write_txt+0, 0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      FARG_LCD_ENVIA_BYTE_dado+0
	CALL       _LCD_ENVIA_BYTE+0
;lcd8.c,86 :: 		*txt++;                            //...da variável txt
	INCF       FARG_LCD_Write_txt+0, 1
;lcd8.c,87 :: 		} while (*txt != '\0');            //...até que o apontamento da variável encontre
	MOVF       FARG_LCD_Write_txt+0, 0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      R1+0
	MOVF       R1+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_LCD_Write10
;lcd8.c,89 :: 		}
	RETURN
; end of _LCD_Write

_LCD_Clr:
;lcd8.c,91 :: 		void LCD_Clr()
;lcd8.c,93 :: 		LCD_ENVIA_BYTE(0,0X01);    //Chama a variável LCD_ENVIA_BYTE para enviar
	CLRF       FARG_LCD_ENVIA_BYTE_end+0
	MOVLW      1
	MOVWF      FARG_LCD_ENVIA_BYTE_dado+0
	CALL       _LCD_ENVIA_BYTE+0
;lcd8.c,96 :: 		delay_ms(10);              //Atraso de 10ms necessário para o correta limpeza do LCD
	MOVLW      26
	MOVWF      R12+0
	MOVLW      248
	MOVWF      R13+0
L_LCD_Clr12:
	DECFSZ     R13+0, 1
	GOTO       L_LCD_Clr12
	DECFSZ     R12+0, 1
	GOTO       L_LCD_Clr12
	NOP
;lcd8.c,97 :: 		}
	RETURN
; end of _LCD_Clr

_LCD_ch:
;lcd8.c,99 :: 		void LCD_ch(unsigned int linha, unsigned int col,short ch)
;lcd8.c,101 :: 		if (linha == 1)                      //Se a variável linha = 1, então
	MOVLW      0
	XORWF      FARG_LCD_ch_linha+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__LCD_ch32
	MOVLW      1
	XORWF      FARG_LCD_ch_linha+0, 0
L__LCD_ch32:
	BTFSS      STATUS+0, 2
	GOTO       L_LCD_ch13
;lcd8.c,104 :: 		...0x80 + o valor da variável col - 1*/
	CLRF       FARG_LCD_ENVIA_BYTE_end+0
	DECF       FARG_LCD_ch_col+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	ADDLW      128
	MOVWF      FARG_LCD_ENVIA_BYTE_dado+0
	CALL       _LCD_ENVIA_BYTE+0
L_LCD_ch13:
;lcd8.c,105 :: 		if (linha == 2)                      //Se a variável linha = 2, então
	MOVLW      0
	XORWF      FARG_LCD_ch_linha+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__LCD_ch33
	MOVLW      2
	XORWF      FARG_LCD_ch_linha+0, 0
L__LCD_ch33:
	BTFSS      STATUS+0, 2
	GOTO       L_LCD_ch14
;lcd8.c,108 :: 		...0xC0 + o valor da variável col - 1*/
	CLRF       FARG_LCD_ENVIA_BYTE_end+0
	DECF       FARG_LCD_ch_col+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	ADDLW      192
	MOVWF      FARG_LCD_ENVIA_BYTE_dado+0
	CALL       _LCD_ENVIA_BYTE+0
L_LCD_ch14:
;lcd8.c,110 :: 		LCD_ENVIA_BYTE(1,ch);                //Chama a função LCD_ENVIA_BYTE para enviar
	MOVLW      1
	MOVWF      FARG_LCD_ENVIA_BYTE_end+0
	MOVF       FARG_LCD_ch_ch+0, 0
	MOVWF      FARG_LCD_ENVIA_BYTE_dado+0
	CALL       _LCD_ENVIA_BYTE+0
;lcd8.c,113 :: 		}
	RETURN
; end of _LCD_ch

_main:
;lcd_prop2.c,3 :: 		void main()
;lcd_prop2.c,6 :: 		ADCON1 = 0X07;                 	//Desliga todos os conversores AD
	MOVLW      7
	MOVWF      ADCON1+0
;lcd_prop2.c,8 :: 		LCD_INI();                       	//Chama a função LCD_INI
	CALL       _LCD_INI+0
;lcd_prop2.c,9 :: 		LCD_Write(1,5,"ACEPIC");      //Chama a função LCD_Write para escrever a
	MOVLW      1
	MOVWF      FARG_LCD_Write_linha+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_linha+1
	MOVLW      5
	MOVWF      FARG_LCD_Write_col+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_col+1
	MOVLW      ?lstr1_lcd_prop2+0
	MOVWF      FARG_LCD_Write_txt+0
	CALL       _LCD_Write+0
;lcd_prop2.c,12 :: 		LCD_Write(2,2,"TEC. E TREIN.");  	//Chama a função LCD_Write para escrever a
	MOVLW      2
	MOVWF      FARG_LCD_Write_linha+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_linha+1
	MOVLW      2
	MOVWF      FARG_LCD_Write_col+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_col+1
	MOVLW      ?lstr2_lcd_prop2+0
	MOVWF      FARG_LCD_Write_txt+0
	CALL       _LCD_Write+0
;lcd_prop2.c,15 :: 		delay_ms(2000);                  		//atraso de 2 segundos
	MOVLW      21
	MOVWF      R11+0
	MOVLW      75
	MOVWF      R12+0
	MOVLW      190
	MOVWF      R13+0
L_main15:
	DECFSZ     R13+0, 1
	GOTO       L_main15
	DECFSZ     R12+0, 1
	GOTO       L_main15
	DECFSZ     R11+0, 1
	GOTO       L_main15
	NOP
;lcd_prop2.c,16 :: 		while(1)                        		//Loop principal
L_main16:
;lcd_prop2.c,18 :: 		LCD_Clr();                  	//Chama função LCD_Clr para limpeza do LCD
	CALL       _LCD_Clr+0
;lcd_prop2.c,19 :: 		for (i=1; i<=16; i++)       	//Laço for incrementando a variável i de 1 à 15
	MOVLW      1
	MOVWF      main_i_L0+0
L_main18:
	MOVF       main_i_L0+0, 0
	SUBLW      16
	BTFSS      STATUS+0, 0
	GOTO       L_main19
;lcd_prop2.c,21 :: 		LCD_Ch(1,i,'*');        	//Chama a função LCD_Ch para escrita de somente
	MOVLW      1
	MOVWF      FARG_LCD_ch_linha+0
	MOVLW      0
	MOVWF      FARG_LCD_ch_linha+1
	MOVF       main_i_L0+0, 0
	MOVWF      FARG_LCD_ch_col+0
	CLRF       FARG_LCD_ch_col+1
	MOVLW      42
	MOVWF      FARG_LCD_ch_ch+0
	CALL       _LCD_ch+0
;lcd_prop2.c,24 :: 		delay_ms(50);           	//Atraso de 50ms
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main21:
	DECFSZ     R13+0, 1
	GOTO       L_main21
	DECFSZ     R12+0, 1
	GOTO       L_main21
	NOP
	NOP
;lcd_prop2.c,19 :: 		for (i=1; i<=16; i++)       	//Laço for incrementando a variável i de 1 à 15
	INCF       main_i_L0+0, 1
;lcd_prop2.c,25 :: 		}
	GOTO       L_main18
L_main19:
;lcd_prop2.c,26 :: 		for (i=1; i<=16; i++)		//Laço for incrementando a variável i de 1 à 15
	MOVLW      1
	MOVWF      main_i_L0+0
L_main22:
	MOVF       main_i_L0+0, 0
	SUBLW      16
	BTFSS      STATUS+0, 0
	GOTO       L_main23
;lcd_prop2.c,28 :: 		LCD_Ch(2,i,'*');        	//Chama a função LCD_Ch para escrita de somente
	MOVLW      2
	MOVWF      FARG_LCD_ch_linha+0
	MOVLW      0
	MOVWF      FARG_LCD_ch_linha+1
	MOVF       main_i_L0+0, 0
	MOVWF      FARG_LCD_ch_col+0
	CLRF       FARG_LCD_ch_col+1
	MOVLW      42
	MOVWF      FARG_LCD_ch_ch+0
	CALL       _LCD_ch+0
;lcd_prop2.c,31 :: 		delay_ms(50);           	//Atraso de 50ms
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main25:
	DECFSZ     R13+0, 1
	GOTO       L_main25
	DECFSZ     R12+0, 1
	GOTO       L_main25
	NOP
	NOP
;lcd_prop2.c,26 :: 		for (i=1; i<=16; i++)		//Laço for incrementando a variável i de 1 à 15
	INCF       main_i_L0+0, 1
;lcd_prop2.c,32 :: 		}
	GOTO       L_main22
L_main23:
;lcd_prop2.c,33 :: 		delay_ms(500); 		   //Atraso de 50ms
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main26:
	DECFSZ     R13+0, 1
	GOTO       L_main26
	DECFSZ     R12+0, 1
	GOTO       L_main26
	DECFSZ     R11+0, 1
	GOTO       L_main26
	NOP
	NOP
;lcd_prop2.c,34 :: 		LCD_Clr();                  	   //Chama função LCD_Clr para limpeza do LCD
	CALL       _LCD_Clr+0
;lcd_prop2.c,35 :: 		LCD_Write(1,5,"ACEPIC");    //Chama a função LCD_Write para escrever a
	MOVLW      1
	MOVWF      FARG_LCD_Write_linha+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_linha+1
	MOVLW      5
	MOVWF      FARG_LCD_Write_col+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_col+1
	MOVLW      ?lstr3_lcd_prop2+0
	MOVWF      FARG_LCD_Write_txt+0
	CALL       _LCD_Write+0
;lcd_prop2.c,38 :: 		LCD_Write(2,2,"TEC. E TREIN.");  	//Chama a função LCD_Write para escrever a
	MOVLW      2
	MOVWF      FARG_LCD_Write_linha+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_linha+1
	MOVLW      2
	MOVWF      FARG_LCD_Write_col+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_col+1
	MOVLW      ?lstr4_lcd_prop2+0
	MOVWF      FARG_LCD_Write_txt+0
	CALL       _LCD_Write+0
;lcd_prop2.c,41 :: 		delay_ms(2000);                  	//atraso de 2 segundos
	MOVLW      21
	MOVWF      R11+0
	MOVLW      75
	MOVWF      R12+0
	MOVLW      190
	MOVWF      R13+0
L_main27:
	DECFSZ     R13+0, 1
	GOTO       L_main27
	DECFSZ     R12+0, 1
	GOTO       L_main27
	DECFSZ     R11+0, 1
	GOTO       L_main27
	NOP
;lcd_prop2.c,42 :: 		}
	GOTO       L_main16
;lcd_prop2.c,43 :: 		}
	GOTO       $+0
; end of _main
