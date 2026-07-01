
_main:
;pisca_leds.c,1 :: 		void main()             //Inicia a função main (principal)
;pisca_leds.c,3 :: 		TRISD = 0b00000000;	//Configura todos os pinos da porta D como saída.
	CLRF       TRISD+0
;pisca_leds.c,4 :: 		PORTD = 0b00000000;     //Coloca toda a porta D em zero (apaga os leds)
	CLRF       PORTD+0
;pisca_leds.c,6 :: 		while(1)		//Começo do loop (infinito)
L_main0:
;pisca_leds.c,8 :: 		PORTD = ~PORTD;	//Troca situação dos pinos na porta D.
	COMF       PORTD+0, 1
;pisca_leds.c,9 :: 		delay_ms(1000);	//Tempo de atraso de 1 segundo.
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main2:
	DECFSZ     R13+0, 1
	GOTO       L_main2
	DECFSZ     R12+0, 1
	GOTO       L_main2
	DECFSZ     R11+0, 1
	GOTO       L_main2
	NOP
	NOP
;pisca_leds.c,10 :: 		}
	GOTO       L_main0
;pisca_leds.c,11 :: 		}   			//Finaliza a função main
	GOTO       $+0
; end of _main
