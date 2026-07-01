
_main:
;T1_ext.c,1 :: 		void main()
;T1_ext.c,3 :: 		TRISD = 0b00000000;  			//Direciona toda a porta D como saída
	CLRF       TRISD+0
;T1_ext.c,4 :: 		PORTD = 0b00000000;   			//Limpa a porta D apagando os LED's
	CLRF       PORTD+0
;T1_ext.c,11 :: 		TMR1L = 0xFA;  		//Parte menos significativa do valor 0XFFFA
	MOVLW      250
	MOVWF      TMR1L+0
;T1_ext.c,12 :: 		TMR1H = 0xFF;  		//Parte mais significativa do valor 0XFFFA
	MOVLW      255
	MOVWF      TMR1H+0
;T1_ext.c,20 :: 		TMR1ON = 1 -> Inicia o contador Timer 1 */
	MOVLW      3
	MOVWF      T1CON+0
;T1_ext.c,22 :: 		while(1)
L_main0:
;T1_ext.c,24 :: 		if (PIR1.TMR1IF == 1) 	//Se ocorrer um overflow no timer 1
	BTFSS      PIR1+0, 0
	GOTO       L_main2
;T1_ext.c,26 :: 		PIR1.TMR1IF = 0;  	//Limpa o Flag sinalizador de overflow
	BCF        PIR1+0, 0
;T1_ext.c,27 :: 		TMR1L = 0xFA;      	//Re-armazena os valores do registradores
	MOVLW      250
	MOVWF      TMR1L+0
;T1_ext.c,28 :: 		TMR1H = 0xFF;       	//...de contagem do Timer 1.
	MOVLW      255
	MOVWF      TMR1H+0
;T1_ext.c,29 :: 		PORTD = ~PORTD;	//Inverte a posição dos pinos da porta D
	COMF       PORTD+0, 1
;T1_ext.c,30 :: 		}
L_main2:
;T1_ext.c,31 :: 		}
	GOTO       L_main0
;T1_ext.c,32 :: 		}
	GOTO       $+0
; end of _main
