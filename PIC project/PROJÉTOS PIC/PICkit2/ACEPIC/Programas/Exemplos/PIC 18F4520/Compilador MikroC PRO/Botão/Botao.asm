
_main:

;Botao.c,1 :: 		void main() {
;Botao.c,2 :: 		TRISD = 0x00;           //Configura toda a porta D como saída
	CLRF        TRISD+0 
;Botao.c,3 :: 		PORTD = 0x00;           //Atribui 0 a toda porta D
	CLRF        PORTD+0 
;Botao.c,5 :: 		...como entrada*/
	BSF         TRISB0_bit+0, 0 
;Botao.c,8 :: 		while(1)
L_main0:
;Botao.c,10 :: 		if (PORTB.RB0 == 0)                 //Se o pino 0 da porta B for igual a 0
	BTFSC       PORTB+0, 0 
	GOTO        L_main2
;Botao.c,13 :: 		...acendendo o LED L1*/
	BTG         PORTD+0, 0 
;Botao.c,14 :: 		delay_ms(300);                //Atraso de 300 ms para debounce
	MOVLW       4
	MOVWF       R11, 0
	MOVLW       12
	MOVWF       R12, 0
	MOVLW       51
	MOVWF       R13, 0
L_main3:
	DECFSZ      R13, 1, 1
	BRA         L_main3
	DECFSZ      R12, 1, 1
	BRA         L_main3
	DECFSZ      R11, 1, 1
	BRA         L_main3
	NOP
	NOP
;Botao.c,15 :: 		}
L_main2:
;Botao.c,16 :: 		}
	GOTO        L_main0
;Botao.c,17 :: 		}
	GOTO        $+0
; end of _main
