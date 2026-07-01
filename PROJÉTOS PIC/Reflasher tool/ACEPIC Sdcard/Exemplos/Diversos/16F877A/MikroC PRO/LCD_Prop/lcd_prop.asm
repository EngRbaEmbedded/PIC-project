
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
	GOTO       L__LCD_ENVIA_BYTE17
	BCF        PORTE+0, 0
	GOTO       L__LCD_ENVIA_BYTE18
L__LCD_ENVIA_BYTE17:
	BSF        PORTE+0, 0
L__LCD_ENVIA_BYTE18:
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
	GOTO       L__LCD_Write19
	MOVLW      1
	XORWF      FARG_LCD_Write_linha+0, 0
L__LCD_Write19:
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
	GOTO       L__LCD_Write20
	MOVLW      2
	XORWF      FARG_LCD_Write_linha+0, 0
L__LCD_Write20:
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
	GOTO       L__LCD_ch21
	MOVLW      1
	XORWF      FARG_LCD_ch_linha+0, 0
L__LCD_ch21:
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
	GOTO       L__LCD_ch22
	MOVLW      2
	XORWF      FARG_LCD_ch_linha+0, 0
L__LCD_ch22:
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
;lcd_prop.c,3 :: 		void main()
;lcd_prop.c,5 :: 		ADCON1 = 0X07;                   	//Desliga todos os conversores AD
	MOVLW      7
	MOVWF      ADCON1+0
;lcd_prop.c,7 :: 		LCD_INI();                       	//Chama a função LCD_INI
	CALL       _LCD_INI+0
;lcd_prop.c,10 :: 		...da coluna 5*/
	MOVLW      1
	MOVWF      FARG_LCD_Write_linha+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_linha+1
	MOVLW      5
	MOVWF      FARG_LCD_Write_col+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_col+1
	MOVLW      ?lstr1_lcd_prop+0
	MOVWF      FARG_LCD_Write_txt+0
	CALL       _LCD_Write+0
;lcd_prop.c,13 :: 		...coluna 2*/
	MOVLW      2
	MOVWF      FARG_LCD_Write_linha+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_linha+1
	MOVLW      2
	MOVWF      FARG_LCD_Write_col+0
	MOVLW      0
	MOVWF      FARG_LCD_Write_col+1
	MOVLW      ?lstr2_lcd_prop+0
	MOVWF      FARG_LCD_Write_txt+0
	CALL       _LCD_Write+0
;lcd_prop.c,14 :: 		while(1);                       	 //Loop principal
L_main15:
	GOTO       L_main15
;lcd_prop.c,15 :: 		}
	GOTO       $+0
; end of _main
