
_main:
	CLRF       main_conta_L0+0
;Timer1_1s.c,1 :: 		void main()
;Timer1_1s.c,5 :: 		TRISD = 0b00000000; //Direciona toda a porta D como saída
	CLRF       TRISD+0
;Timer1_1s.c,6 :: 		PORTD = 0b00000000; //Limpa a porta D apagando os LED's
	CLRF       PORTD+0
;Timer1_1s.c,13 :: 		TMR1L = 0xDC;  	    //Parte menos significativa do valor 0X0BDC
	MOVLW      220
	MOVWF      TMR1L+0
;Timer1_1s.c,14 :: 		TMR1H = 0x0B;  	    //Parte mais significativa do valor 0X0BDC
	MOVLW      11
	MOVWF      TMR1H+0
;Timer1_1s.c,22 :: 		TMR1ON = 1 -> Inicia o contador Timer 1 */
	MOVLW      49
	MOVWF      T1CON+0
;Timer1_1s.c,24 :: 		while(1)
L_main0:
;Timer1_1s.c,26 :: 		if (PIR1.TMR1IF == 1) 	//Se ocorrer um overflow no timer 1
	BTFSS      PIR1+0, 0
	GOTO       L_main2
;Timer1_1s.c,28 :: 		PIR1.TMR1IF = 0;  	//Limpa o Flag sinalizador de overflow
	BCF        PIR1+0, 0
;Timer1_1s.c,29 :: 		TMR1L = 0xDC;       	//Re-armazena os valores do registradores
	MOVLW      220
	MOVWF      TMR1L+0
;Timer1_1s.c,30 :: 		TMR1H = 0x0B;       	//...de contagem do Timer 1.
	MOVLW      11
	MOVWF      TMR1H+0
;Timer1_1s.c,31 :: 		if (conta >= 4)     	//Se variável conta >= 4 -> (4 x 250ms)
	MOVLW      128
	XORWF      main_conta_L0+0, 0
	MOVWF      R0+0
	MOVLW      128
	XORLW      4
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_main3
;Timer1_1s.c,33 :: 		PORTD = ~PORTD;  	//Inverte os níveis lógicos da porta D
	COMF       PORTD+0, 1
;Timer1_1s.c,34 :: 		conta = 0;       	//Zera a variável conta
	CLRF       main_conta_L0+0
;Timer1_1s.c,35 :: 		}
L_main3:
;Timer1_1s.c,36 :: 		conta++;            	//Incrementa a variável conta
	INCF       main_conta_L0+0, 1
;Timer1_1s.c,37 :: 		}
L_main2:
;Timer1_1s.c,38 :: 		}
	GOTO       L_main0
;Timer1_1s.c,39 :: 		}
	GOTO       $+0
; end of _main
