
_main:
;uart2.c,3 :: 		void main() {
;uart2.c,5 :: 		TRISD = 0x00;                             //Direciona toda a porta D como saída
	CLRF       TRISD+0
;uart2.c,6 :: 		PORTD = 0x00;                             //Limpa a porta D
	CLRF       PORTD+0
;uart2.c,9 :: 		Uart1_Init(9600);
	MOVLW      51
	MOVWF      SPBRG+0
	BSF        TXSTA+0, 2
	CALL       _UART1_Init+0
;uart2.c,10 :: 		delay_ms(100);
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
;uart2.c,11 :: 		Uart1_Write('t');
	MOVLW      116
	MOVWF      FARG_UART1_Write_data_+0
	CALL       _UART1_Write+0
;uart2.c,13 :: 		do {
L_main1:
;uart2.c,14 :: 		if (Uart1_Data_Ready())                     // Se algum dado for recebido
	CALL       _UART1_Data_Ready+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main3
;uart2.c,16 :: 		i = Uart1_Read();                    // Lê o dado recebido
	CALL       _UART1_Read+0
	MOVF       R0+0, 0
	MOVWF      _i+0
;uart2.c,17 :: 		Uart1_Write(Uart1_Read());                      // Envia o dado pela serial novamente
	CALL       _UART1_Read+0
	MOVF       R0+0, 0
	MOVWF      FARG_UART1_Write_data_+0
	CALL       _UART1_Write+0
;uart2.c,18 :: 		if (i=='a') PORTD.F0 = 1;            //Se o caracter for 'a', acende o LED 1
	MOVF       _i+0, 0
	XORLW      97
	BTFSS      STATUS+0, 2
	GOTO       L_main4
	BSF        PORTD+0, 0
L_main4:
;uart2.c,19 :: 		if (i=='b') PORTD.F0 = 0;            //Se o caracter for 'b', apaga o LED 1
	MOVF       _i+0, 0
	XORLW      98
	BTFSS      STATUS+0, 2
	GOTO       L_main5
	BCF        PORTD+0, 0
L_main5:
;uart2.c,20 :: 		}
L_main3:
;uart2.c,21 :: 		} while (1);
	GOTO       L_main1
;uart2.c,22 :: 		}
	GOTO       $+0
; end of _main
