
_main:

;Pisca LED.c,4 :: 		void main() {
;Pisca LED.c,5 :: 		TRISD = 0x00;
	CLRF        TRISD+0 
;Pisca LED.c,6 :: 		PORTD = 0x00;
	CLRF        PORTD+0 
;Pisca LED.c,8 :: 		while(1){
L_main0:
;Pisca LED.c,9 :: 		PORTD = ~PORTD;
	COMF        PORTD+0, 1 
;Pisca LED.c,10 :: 		delay_ms(1000);
	MOVLW       11
	MOVWF       R11, 0
	MOVLW       38
	MOVWF       R12, 0
	MOVLW       93
	MOVWF       R13, 0
L_main2:
	DECFSZ      R13, 1, 1
	BRA         L_main2
	DECFSZ      R12, 1, 1
	BRA         L_main2
	DECFSZ      R11, 1, 1
	BRA         L_main2
	NOP
	NOP
;Pisca LED.c,11 :: 		}
	GOTO        L_main0
;Pisca LED.c,13 :: 		}
	GOTO        $+0
; end of _main
