
_main:

;UART.c,1 :: 		void main() {
;UART.c,3 :: 		TRISB0_bit = 1;                         //Faz o bit b0 como entrada e o restante como saída
	BSF         TRISB0_bit+0, 0 
;UART.c,7 :: 		...dados e sem paridade*/
	MOVLW       25
	MOVWF       SPBRG+0 
	BSF         TXSTA+0, 2, 0
	CALL        _UART1_Init+0, 0
;UART.c,9 :: 		while (1)                                     //Loop principal
L_main0:
;UART.c,12 :: 		...for pressionado*/
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	CLRF        FARG_Button_pin+0 
	MOVLW       150
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main2
;UART.c,13 :: 		UART1_Write('A');                //Envia o caracter "A" pela serial.
	MOVLW       65
	MOVWF       FARG_UART1_Write_data_+0 
	CALL        _UART1_Write+0, 0
L_main2:
;UART.c,14 :: 		}
	GOTO        L_main0
;UART.c,15 :: 		}
	GOTO        $+0
; end of _main
