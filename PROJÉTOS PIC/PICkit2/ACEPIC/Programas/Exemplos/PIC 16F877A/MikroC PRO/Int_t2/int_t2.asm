
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0
;int_t2.c,3 :: 		void interrupt()
;int_t2.c,5 :: 		if (PIR1.TMR2IF == 1) 		//Se ocorrer um overflow no timer 2
	BTFSS      PIR1+0, 1
	GOTO       L_interrupt0
;int_t2.c,7 :: 		PIR1.TMR2IF = 0;  	//Limpa o Flag sinalizador de overflow
	BCF        PIR1+0, 1
;int_t2.c,8 :: 		TMR2 = 55;       		//Re-armazena os valores do registradores
	MOVLW      55
	MOVWF      TMR2+0
;int_t2.c,9 :: 		PR2 = 200;       		//...de contagem do Timer 2.
	MOVLW      200
	MOVWF      PR2+0
;int_t2.c,10 :: 		if (conta >= 40)     	//Se variável conta >= 40-> (40x 25ms)
	MOVLW      128
	XORWF      _conta+0, 0
	MOVWF      R0+0
	MOVLW      128
	XORLW      40
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_interrupt1
;int_t2.c,12 :: 		PORTD = ~PORTD;  	//Inverte os níveis lógicos da porta D
	COMF       PORTD+0, 1
;int_t2.c,13 :: 		conta = 0;       		//Zera a variável conta
	CLRF       _conta+0
;int_t2.c,14 :: 		}
L_interrupt1:
;int_t2.c,15 :: 		conta++;            		//Incrementa a variável conta
	INCF       _conta+0, 1
;int_t2.c,16 :: 		}
L_interrupt0:
;int_t2.c,17 :: 		}
L__interrupt4:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:
;int_t2.c,19 :: 		void main()
;int_t2.c,21 :: 		TRISD = 0;  			//Direciona toda a porta D como saída
	CLRF       TRISD+0
;int_t2.c,22 :: 		PORTD = 0;   			//Limpa a porta D apagando os LED's
	CLRF       PORTD+0
;int_t2.c,24 :: 		TMR2 = 55;   			//Valor inicial para o contador TMR2  = 55
	MOVLW      55
	MOVWF      TMR2+0
;int_t2.c,25 :: 		PR2 = 200;  			//Valor inicial para o limite de contagem PR2 = 200
	MOVLW      200
	MOVWF      PR2+0
;int_t2.c,31 :: 		T2CKPS1 e T2CKPS0 em nível lógico 1 para ajuste do prestcaler */
	MOVLW      127
	MOVWF      T2CON+0
;int_t2.c,32 :: 		INTCON = 0b11000000;	//Habilita a interrupção global e de periféricos (GIE e PEIE)
	MOVLW      192
	MOVWF      INTCON+0
;int_t2.c,33 :: 		PIE1.TMR2IE = 1;		//Habilita a interrupção do Timer 2
	BSF        PIE1+0, 1
;int_t2.c,35 :: 		while(1);
L_main2:
	GOTO       L_main2
;int_t2.c,37 :: 		}
	GOTO       $+0
; end of _main
