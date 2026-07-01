
_main:
	CLRF       main_conta_L0+0
;timer2_1s.c,1 :: 		void main()
;timer2_1s.c,5 :: 		TRISD = 0b00000000; //Direciona toda a porta D como saída
	CLRF       TRISD+0
;timer2_1s.c,6 :: 		PORTD = 0b00000000; //Limpa a porta D apagando os LED's
	CLRF       PORTD+0
;timer2_1s.c,8 :: 		TMR2 = 0;   	    //Valor inicial para o contador TMR2
	CLRF       TMR2+0
;timer2_1s.c,9 :: 		PR2 = 195;  	    //Valor inicial para o limite de contagem PR2
	MOVLW      195
	MOVWF      PR2+0
;timer2_1s.c,15 :: 		T2CKPS1 e T2CKPS0 em nível lógico 1 para ajuste do postcaler */
	MOVLW      127
	MOVWF      T2CON+0
;timer2_1s.c,17 :: 		while(1)
L_main0:
;timer2_1s.c,19 :: 		if (PIR1.TMR2IF == 1) 	//Se ocorrer um overflow no timer 2
	BTFSS      PIR1+0, 1
	GOTO       L_main2
;timer2_1s.c,21 :: 		PIR1.TMR2IF = 0;  	//Limpa o Flag sinalizador de overflow
	BCF        PIR1+0, 1
;timer2_1s.c,22 :: 		TMR2 = 0;       	//Re-armazena os valores do registradores
	CLRF       TMR2+0
;timer2_1s.c,23 :: 		PR2 = 195;       	//...de contagem do Timer 2.
	MOVLW      195
	MOVWF      PR2+0
;timer2_1s.c,24 :: 		if (conta >= 40)     	//Se variável conta >= 40-> (40x 25ms)
	MOVLW      128
	XORWF      main_conta_L0+0, 0
	MOVWF      R0+0
	MOVLW      128
	XORLW      40
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_main3
;timer2_1s.c,26 :: 		PORTD = ~PORTD;  	//Inverte os níveis lógicos da porta D
	COMF       PORTD+0, 1
;timer2_1s.c,27 :: 		conta = 0;       	//Zera a variável conta
	CLRF       main_conta_L0+0
;timer2_1s.c,28 :: 		}
L_main3:
;timer2_1s.c,29 :: 		conta++;            	//Incrementa a variável conta
	INCF       main_conta_L0+0, 1
;timer2_1s.c,30 :: 		}
L_main2:
;timer2_1s.c,31 :: 		}
	GOTO       L_main0
;timer2_1s.c,32 :: 		}
	GOTO       $+0
; end of _main
