
_main:
;uart1.c,1 :: 		void main() {
;uart1.c,3 :: 		OPTION_REG.F7 = 0;    		//Habilita os resistores de Pull-up
	BCF        OPTION_REG+0, 7
;uart1.c,4 :: 		TRISB = 0x0F;         			//Faz os bits b0 à b3 como entrada e o restante como saída
	MOVLW      15
	MOVWF      TRISB+0
;uart1.c,5 :: 		PORTB = 0x00;         			//Limpa porta B
	CLRF       PORTB+0
;uart1.c,8 :: 		...dados e sem paridade*/
	MOVLW      51
	MOVWF      SPBRG+0
	BSF        TXSTA+0, 2
	CALL       _UART1_Init+0
;uart1.c,10 :: 		while (1)             			//Loop principal
L_main0:
;uart1.c,13 :: 		...for pressionado*/
	MOVLW      PORTB+0
	MOVWF      FARG_Button_port+0
	CLRF       FARG_Button_pin+0
	MOVLW      150
	MOVWF      FARG_Button_time_ms+0
	CLRF       FARG_Button_active_state+0
	CALL       _Button+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main2
;uart1.c,14 :: 		Uart1_Write('A');        		//Envia o caracter "A" pela serial.
	MOVLW      65
	MOVWF      FARG_UART1_Write_data_+0
	CALL       _UART1_Write+0
L_main2:
;uart1.c,15 :: 		}
	GOTO       L_main0
;uart1.c,16 :: 		}
	GOTO       $+0
; end of _main
