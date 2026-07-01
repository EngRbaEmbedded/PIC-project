
_main:

;button_def.c,3 :: 		void main()
;button_def.c,5 :: 		TRISB0_bit = 1; //Configura o bit 0 da porta B como entrada
	BSF         TRISB0_bit+0, 0 
;button_def.c,6 :: 		TRISD = 0x00;   //Configura toda a porta D como saída
	CLRF        TRISD+0 
;button_def.c,7 :: 		PORTD = 0x00;   //Limpa portaD -> apaga os Led's
	CLRF        PORTD+0 
;button_def.c,9 :: 		while(1)
L_main0:
;button_def.c,12 :: 		...for igual a zero*/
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
;button_def.c,14 :: 		...-> acende o LED 1*/
	BTG         PORTD+0, 0 
L_main2:
;button_def.c,15 :: 		}
	GOTO        L_main0
;button_def.c,16 :: 		}
	GOTO        $+0
; end of _main
