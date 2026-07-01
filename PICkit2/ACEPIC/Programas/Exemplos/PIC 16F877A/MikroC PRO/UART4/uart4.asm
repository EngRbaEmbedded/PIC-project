
_trata_serial:
;uart4.c,5 :: 		void trata_serial()	//Função para tratamento dos caracteres recebidos pela serial
;uart4.c,9 :: 		if ((rec[0] == 'L') && (rec[1] == 'D') && (rec[2] == '1'))
	MOVF       _rec+0, 0
	XORLW      76
	BTFSS      STATUS+0, 2
	GOTO       L_trata_serial2
	MOVF       _rec+1, 0
	XORLW      68
	BTFSS      STATUS+0, 2
	GOTO       L_trata_serial2
	MOVF       _rec+2, 0
	XORLW      49
	BTFSS      STATUS+0, 2
	GOTO       L_trata_serial2
L__trata_serial12:
;uart4.c,11 :: 		PORTD.F0 = 1;   //Se as condições acima forem satisfeitas, acende o LED1
	BSF        PORTD+0, 0
L_trata_serial2:
;uart4.c,15 :: 		if ((rec[0] == 'D') && (rec[1] == 'L') && (rec[2] == '1'))
	MOVF       _rec+0, 0
	XORLW      68
	BTFSS      STATUS+0, 2
	GOTO       L_trata_serial5
	MOVF       _rec+1, 0
	XORLW      76
	BTFSS      STATUS+0, 2
	GOTO       L_trata_serial5
	MOVF       _rec+2, 0
	XORLW      49
	BTFSS      STATUS+0, 2
	GOTO       L_trata_serial5
L__trata_serial11:
;uart4.c,17 :: 		PORTD.F0 = 0;   //Se as condições acima forem satisfeitas, acende o LED1
	BCF        PORTD+0, 0
L_trata_serial5:
;uart4.c,18 :: 		}
	RETURN
; end of _trata_serial

_main:
;uart4.c,20 :: 		void main()
;uart4.c,22 :: 		TRISD = 0x00;      //Direciona a porta D toda como saída
	CLRF       TRISD+0
;uart4.c,23 :: 		PORTD = 0x00;      //Limpa a porta D
	CLRF       PORTD+0
;uart4.c,25 :: 		Uart1_Init(9600); //Inicializa USART (8 bits, baud rate 9600, sem paridade..)
	MOVLW      51
	MOVWF      SPBRG+0
	BSF        TXSTA+0, 2
	CALL       _UART1_Init+0
;uart4.c,26 :: 		delay_ms(100);    //Atraso de 100ms para estabilizar a USART
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main6:
	DECFSZ     R13+0, 1
	GOTO       L_main6
	DECFSZ     R12+0, 1
	GOTO       L_main6
	DECFSZ     R11+0, 1
	GOTO       L_main6
	NOP
;uart4.c,28 :: 		i = 0;            //Zera a variável i
	CLRF       _i+0
;uart4.c,30 :: 		while(1)
L_main7:
;uart4.c,32 :: 		if (Uart1_Data_ready())   //Se algum dado for recebido
	CALL       _UART1_Data_Ready+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main9
;uart4.c,34 :: 		buff = Uart1_Read();   //Guarda o dado na variável buff
	CALL       _UART1_Read+0
	MOVF       R0+0, 0
	MOVWF      _buff+0
;uart4.c,35 :: 		UART1_Write(buff);     //Reenvia o dado pela serial
	MOVF       R0+0, 0
	MOVWF      FARG_UART1_Write_data_+0
	CALL       _UART1_Write+0
;uart4.c,36 :: 		rec[i] = buff;         //Armazena na posição i da matriz
	MOVF       _i+0, 0
	ADDLW      _rec+0
	MOVWF      FSR
	MOVF       _buff+0, 0
	MOVWF      INDF+0
;uart4.c,37 :: 		i++;                   //Incrementa a variável i
	INCF       _i+0, 1
;uart4.c,39 :: 		if (buff==0x0d)        //Se o dado recebido for 0x0d (Enter)
	MOVF       _buff+0, 0
	XORLW      13
	BTFSS      STATUS+0, 2
	GOTO       L_main10
;uart4.c,41 :: 		trata_serial();    //Desvia para a função trata_serial()
	CALL       _trata_serial+0
;uart4.c,42 :: 		i=0;               //Zera a variável i
	CLRF       _i+0
;uart4.c,43 :: 		}
L_main10:
;uart4.c,44 :: 		}
L_main9:
;uart4.c,45 :: 		}
	GOTO       L_main7
;uart4.c,46 :: 		}
	GOTO       $+0
; end of _main
