
_main:

;Watch.c,1 :: 		void main() {
;Watch.c,3 :: 		...como entrada*/
	BSF         _main+0, 0 
;Watch.c,4 :: 		TRISD = 0x00;           //Configura toda a porta D como saída
	CLRF        TRISD+0 
;Watch.c,5 :: 		PORTD = 0x00;           //Atribui 0 a toda porta D
	CLRF        PORTD+0 
;Watch.c,7 :: 		while(1)
L_main0:
;Watch.c,9 :: 		if (PORTB.RB0 == 0)        //Se o pino 0 da porta B for igual a 0
	BTFSC       PORTB+0, 0 
	GOTO        L_main2
;Watch.c,11 :: 		PORTD = 0xFF;           //Liga todos os LEDS
	MOVLW       255
	MOVWF       PORTD+0 
;Watch.c,12 :: 		asm{CLRWDT};            //Limpa o Watchdog
	CLRWDT
;Watch.c,13 :: 		}
L_main2:
;Watch.c,14 :: 		}
	GOTO        L_main0
;Watch.c,15 :: 		}
	GOTO        $+0
; end of _main
