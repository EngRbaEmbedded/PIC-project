
_trata_serial:

;UART_3.c,4 :: 		void trata_serial() 	//Função para tratamento dos caracteres recebidos pela serial
;UART_3.c,8 :: 		if ((rec[0] == 'L') && (rec[1] == 'D') && (rec[2] == '1'))
	MOVF        _rec+0, 0 
	XORLW       76
	BTFSS       STATUS+0, 2 
	GOTO        L_trata_serial2
	MOVF        _rec+1, 0 
	XORLW       68
	BTFSS       STATUS+0, 2 
	GOTO        L_trata_serial2
	MOVF        _rec+2, 0 
	XORLW       49
	BTFSS       STATUS+0, 2 
	GOTO        L_trata_serial2
L__trata_serial11:
;UART_3.c,10 :: 		RD0_bit = 1;    	//Se as condições acima forem satisfeitas, acende o LED1
	BSF         RD0_bit+0, 0 
L_trata_serial2:
;UART_3.c,14 :: 		if ((rec[0] == 'D') && (rec[1] == 'L') && (rec[2] == '1'))
	MOVF        _rec+0, 0 
	XORLW       68
	BTFSS       STATUS+0, 2 
	GOTO        L_trata_serial5
	MOVF        _rec+1, 0 
	XORLW       76
	BTFSS       STATUS+0, 2 
	GOTO        L_trata_serial5
	MOVF        _rec+2, 0 
	XORLW       49
	BTFSS       STATUS+0, 2 
	GOTO        L_trata_serial5
L__trata_serial10:
;UART_3.c,16 :: 		RD0_bit = 0;    	//Se as condições acima forem satisfeitas, acende o LED1
	BCF         RD0_bit+0, 0 
L_trata_serial5:
;UART_3.c,17 :: 		}
	RETURN      0
; end of _trata_serial

_main:

;UART_3.c,19 :: 		void main()
;UART_3.c,21 :: 		TRISD = 0x00;       			//Direciona a porta D toda como saída
	CLRF        TRISD+0 
;UART_3.c,22 :: 		PORTD = 0x00;       			//Limpa a porta D
	CLRF        PORTD+0 
;UART_3.c,24 :: 		UART1_Init(19200);			//Inicializa USART (8 bits, baud rate 9600, sem paridade..)
	MOVLW       25
	MOVWF       SPBRG+0 
	BSF         TXSTA+0, 2, 0
	CALL        _UART1_Init+0, 0
;UART_3.c,26 :: 		I = 0;                			//Zera a variável i
	CLRF        _i+0 
;UART_3.c,28 :: 		while(1) {
L_main6:
;UART_3.c,29 :: 		if (UART1_Data_Ready())     	//Se existir um caractere no buffer da serial
	CALL        _UART1_Data_Ready+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main8
;UART_3.c,32 :: 		...ção indicada pela variável i matriz 'rec' */
	MOVLW       _rec+0
	MOVWF       FLOC__main+0 
	MOVLW       hi_addr(_rec+0)
	MOVWF       FLOC__main+1 
	MOVF        _i+0, 0 
	ADDWF       FLOC__main+0, 1 
	MOVLW       0
	BTFSC       _i+0, 7 
	MOVLW       255
	ADDWFC      FLOC__main+1, 1 
	CALL        _UART1_Read+0, 0
	MOVFF       FLOC__main+0, FSR1L
	MOVFF       FLOC__main+1, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
;UART_3.c,33 :: 		i++;                     	//Incrementa a variável i
	INCF        _i+0, 1 
;UART_3.c,36 :: 		...a 0x0D (código hexa para o ASCII <enter> */
	DECF        _i+0, 0 
	MOVWF       R0 
	MOVLW       0
	BTFSC       _i+0, 7 
	MOVLW       255
	MOVWF       R1 
	MOVLW       0
	SUBWFB      R1, 1 
	MOVLW       _rec+0
	ADDWF       R0, 0 
	MOVWF       FSR0L 
	MOVLW       hi_addr(_rec+0)
	ADDWFC      R1, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	XORLW       13
	BTFSS       STATUS+0, 2 
	GOTO        L_main9
;UART_3.c,38 :: 		trata_serial();      	//Sendo 0x0D, vai para a função trata_serial
	CALL        _trata_serial+0, 0
;UART_3.c,40 :: 		...o posicionamento da matriz*/
	CLRF        _i+0 
;UART_3.c,41 :: 		}
L_main9:
;UART_3.c,42 :: 		}
L_main8:
;UART_3.c,43 :: 		}
	GOTO        L_main6
;UART_3.c,44 :: 		}
	GOTO        $+0
; end of _main
