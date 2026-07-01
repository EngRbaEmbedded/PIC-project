
_main:
;timer_0.c,1 :: 		void main()
;timer_0.c,3 :: 		TRISD = 0;                //Direciona toda a porta D como saída
	CLRF       TRISD+0
;timer_0.c,4 :: 		PORTD = 0;                //Limpa a porta D apagando os LED's
	CLRF       PORTD+0
;timer_0.c,14 :: 		PS2, PS1 e PS0 = 0 -> Prescale = 1:2*/
	MOVLW      128
	MOVWF      OPTION_REG+0
;timer_0.c,15 :: 		TMR0 = 156;              //Valor Inicial para o timer 0
	MOVLW      156
	MOVWF      TMR0+0
;timer_0.c,17 :: 		while(1)
L_main0:
;timer_0.c,19 :: 		if (INTCON.T0IF == 1) //Se ocorrer um overflow no timer 0
	BTFSS      INTCON+0, 2
	GOTO       L_main2
;timer_0.c,21 :: 		INTCON.T0IF = 0;  //Limpa o Flag sinalizador de overflow
	BCF        INTCON+0, 2
;timer_0.c,22 :: 		TMR0 = 156;       //Retoma o valor inicial para o Timer 0
	MOVLW      156
	MOVWF      TMR0+0
;timer_0.c,24 :: 		...os LED's*/
	COMF       PORTD+0, 1
;timer_0.c,25 :: 		}
L_main2:
;timer_0.c,26 :: 		}
	GOTO       L_main0
;timer_0.c,27 :: 		}
	GOTO       $+0
; end of _main
