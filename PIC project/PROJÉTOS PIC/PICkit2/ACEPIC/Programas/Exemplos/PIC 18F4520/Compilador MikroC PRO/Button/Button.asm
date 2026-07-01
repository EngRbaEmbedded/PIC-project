
_main:

;Button.c,1 :: 		void main() {
;Button.c,2 :: 		TRISB0_bit = 1; 	//Configura o bit 0 da porta B como entrada
	BSF         TRISB0_bit+0, 0 
;Button.c,3 :: 		TRISD = 0x00;   	//Configura toda a porta D como saída
	CLRF        TRISD+0 
;Button.c,4 :: 		PORTD = 0x00;   	//Apaga todos os LEDs
	CLRF        PORTD+0 
;Button.c,6 :: 		while(1)
L_main0:
;Button.c,8 :: 		if (Button(&PORTB,0,150,0)) 	//Se o bit 0 da porta B for zero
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
;Button.c,10 :: 		...porta D*/
	BTG         PORTD+0, 0 
L_main2:
;Button.c,11 :: 		}
	GOTO        L_main0
;Button.c,12 :: 		}
	GOTO        $+0
; end of _main
