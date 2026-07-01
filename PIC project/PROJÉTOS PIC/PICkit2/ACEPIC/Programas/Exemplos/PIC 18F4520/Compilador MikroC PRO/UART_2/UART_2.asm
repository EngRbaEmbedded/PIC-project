
_main:

;UART_2.c,3 :: 		void main() {
;UART_2.c,5 :: 		TRISD = 0x00;                    //Direciona toda a porta D como saída
	CLRF        TRISD+0 
;UART_2.c,6 :: 		PORTD = 0x00;                    //Limpa a porta D
	CLRF        PORTD+0 
;UART_2.c,9 :: 		UART1_Init(19200);
	MOVLW       25
	MOVWF       SPBRG+0 
	BSF         TXSTA+0, 2, 0
	CALL        _UART1_Init+0, 0
;UART_2.c,10 :: 		UART1_Write_Text("Iniciando...\r\n");  //Escreve o texto e muda para a próxima linha
	MOVLW       ?lstr1_UART_2+0
	MOVWF       FARG_UART1_Write_Text_uart_text+0 
	MOVLW       hi_addr(?lstr1_UART_2+0)
	MOVWF       FARG_UART1_Write_Text_uart_text+1 
	CALL        _UART1_Write_Text+0, 0
;UART_2.c,12 :: 		do {
L_main0:
;UART_2.c,13 :: 		if (UART1_Data_Ready())     	// Se algum dado for recebido
	CALL        _UART1_Data_Ready+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main3
;UART_2.c,15 :: 		i = UART1_Read();            // Lê o dado recebido
	CALL        _UART1_Read+0, 0
	MOVF        R0, 0 
	MOVWF       _i+0 
;UART_2.c,16 :: 		UART1_Write(i);             	// Envia o dado pela serial novamente
	MOVF        R0, 0 
	MOVWF       FARG_UART1_Write_data_+0 
	CALL        _UART1_Write+0, 0
;UART_2.c,17 :: 		if (i=='a') RD0_bit = 1;    	//Se o caracter for 'a', acende o LED 1
	MOVF        _i+0, 0 
	XORLW       97
	BTFSS       STATUS+0, 2 
	GOTO        L_main4
	BSF         RD0_bit+0, 0 
L_main4:
;UART_2.c,18 :: 		if (i=='b') RD0_bit = 0;    	//Se o caracter for 'b', apaga o LED 1
	MOVF        _i+0, 0 
	XORLW       98
	BTFSS       STATUS+0, 2 
	GOTO        L_main5
	BCF         RD0_bit+0, 0 
L_main5:
;UART_2.c,19 :: 		}
L_main3:
;UART_2.c,20 :: 		} while (1);
	GOTO        L_main0
;UART_2.c,21 :: 		}
	GOTO        $+0
; end of _main
