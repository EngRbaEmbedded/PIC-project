
_main:
;uart3.c,1 :: 		void main()
;uart3.c,4 :: 		UART1_Init(9600);
	MOVLW      51
	MOVWF      SPBRG+0
	BSF        TXSTA+0, 2
	CALL       _UART1_Init+0
;uart3.c,5 :: 		Delay_ms(100);      //Atraso de 100ms para estabilizar a USART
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
;uart3.c,7 :: 		while (1) {
L_main1:
;uart3.c,8 :: 		UART1_Write_Text("ACEPIC");  //Envia a string ACEPIC para a serial
	MOVLW      ?lstr1_uart3+0
	MOVWF      FARG_UART1_Write_Text_uart_text+0
	CALL       _UART1_Write_Text+0
;uart3.c,9 :: 		delay_ms(1000);              //Atraso de 1 segundo
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main3:
	DECFSZ     R13+0, 1
	GOTO       L_main3
	DECFSZ     R12+0, 1
	GOTO       L_main3
	DECFSZ     R11+0, 1
	GOTO       L_main3
	NOP
	NOP
;uart3.c,10 :: 		}
	GOTO       L_main1
;uart3.c,11 :: 		}
	GOTO       $+0
; end of _main
